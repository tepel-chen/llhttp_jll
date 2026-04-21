using llhttp_jll
using Test

@testset "llhttp_jll" begin
    path = llhttp_jll.libllhttp()
    @test isfile(path)
    @test endswith(path, ".so") || occursin(".so.", path)
    @test llhttp_jll.llhttp_version == v"9.3.1"
end
