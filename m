From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python packages.holidays 0.10.1
Date: Tue, 10 Mar 2020 17:17:34 +0000
Message-ID: <82162.rc390479419@nixpkgs.nixlore.dev>
In-Reply-To: <82162.patch.311de1dd1da4@nixpkgs.nixlore.dev>
References: <82162@nixpkgs.nixlore.dev> <82162.patch.311de1dd1da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82162#discussion_r390479419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymeeus/default.nix b/pkgs/development/python-modules/pymeeus/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    pytest .
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/architest/pymeeus;

```suggestion
    homepage = "https://github.com/architest/pymeeus";
```
