From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Sat, 17 Nov 2018 15:01:44 +0000
Message-ID: <50415.c439623404@nixpkgs.nixlore.dev>
In-Reply-To: <50415@nixpkgs.nixlore.dev>
References: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415#issuecomment-439623404
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well your attempt at getting this to work has gotten us *further*, but not quite at the finishing line yet, as I get this output from the final line, `plot(x,y)`, in the above series of commands:
```julia
1-element Array{PyCall.PyObject,1}:
 PyObject <matplotlib.lines.Line2D object at 0x7f15e4102c88>
```
but no plot window appears.
