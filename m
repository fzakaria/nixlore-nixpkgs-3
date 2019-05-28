From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaverwps-t6x: 1.6.3 -> 1.6.5
Date: Tue, 28 May 2019 13:59:01 +0000
Message-ID: <62134.rc288119311@nixpkgs.nixlore.dev>
In-Reply-To: <62134.patch.45e517b1009a@nixpkgs.nixlore.dev>
References: <62134@nixpkgs.nixlore.dev> <62134.patch.45e517b1009a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62134#discussion_r288119311
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/reaver-wps-t6x/default.nix b/pkgs/tools/networking/reaver-wps-t6x/default.nix
> @@ -1,26 +1,21 @@
> [...]
> -    sha256 = "1bccwp67q1q0h5m38gqxn9imq5rb75jbmv7fjr2n38v10jcga2pb";
> +    sha256 = "03v5jyb4if74rpg0mcd8700snb120b6w2gnsa3aqdgj5676ic5dn";
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ libpcap pixiewps ];
>  
>    preConfigure = "cd src";

```suggestion
  sourceRoot = "source/src";
```
