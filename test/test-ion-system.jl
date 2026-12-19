using Test
using SafeTestsets

begin
    @safetestset "subshells" begin
        include("ion_system/subshells.jl")
    end

    @safetestset "IonSysten" begin
        include("ion_system/impl.jl")
    end

    @safetestset "FormFactors" begin

        withenv("LD_LIBRARY_PATH" => nothing) do
            # Your Pkg.develop / test invocation that triggers CondaPkg
            import Pkg
            Pkg.develop(path = "XDaveWrapper")
            include("ion_system/form_factor/PaulingSherman.jl")
        end
    end
end
