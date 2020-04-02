From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 02 Apr 2020 00:50:37 +0000
Message-ID: <61253.rc401992387@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.6c1154f4ed46@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.6c1154f4ed46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401992387
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorpack/default.nix b/pkgs/development/python-modules/tensorpack/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  version = "0.10";
> +  disabled=!isPy3k;
> +
> +  src = fetchFromGitHub {
> +      owner = pname;
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "sha256:046nj1y8rl0zsp6q2x7vbhnphq21xbyyjpndi8f2rv9hx9nbxyjv";

```suggestion
      sha256 = "046nj1y8rl0zsp6q2x7vbhnphq21xbyyjpndi8f2rv9hx9nbxyjv";
```
One more
