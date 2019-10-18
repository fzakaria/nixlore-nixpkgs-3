From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocotb: init at 1.2.0
Date: Fri, 18 Oct 2019 16:02:57 +0000
Message-ID: <71288.rc336564236@nixpkgs.nixlore.dev>
In-Reply-To: <71288.patch.2924904d95e9@nixpkgs.nixlore.dev>
References: <71288@nixpkgs.nixlore.dev> <71288.patch.2924904d95e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71288#discussion_r336564236
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    make test
> +  '';
> +
> +  meta = {
> +    description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
> +    homepage = https://github.com/cocotb/cocotb;
> +    license = stdenv.lib.licenses.bsd3;
> +    maintainers = with stdenv.lib.maintainers; [ matthuszagh ];

```suggestion
    maintainers = with maintainers; [ matthuszagh ];
```
