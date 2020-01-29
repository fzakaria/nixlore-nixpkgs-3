From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:40:04 +0000
Message-ID: <78772.rc372497509@nixpkgs.nixlore.dev>
In-Reply-To: <78772.r350238184@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.r350238184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372497509
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Proxy server that can tunnel among remote servers by regex rules";
> +    homepage = "https://github.com/qwj/python-proxy";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [];

add yourself as maintainer please
