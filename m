From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piper: 0.2.902 -> 0.2.903
Date: Mon, 28 Jan 2019 18:21:04 +0000
Message-ID: <54770.rc251534392@nixpkgs.nixlore.dev>
In-Reply-To: <54770.patch.db60e251b760@nixpkgs.nixlore.dev>
References: <54770@nixpkgs.nixlore.dev> <54770.patch.db60e251b760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54770#discussion_r251534392
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/piper/default.nix b/pkgs/os-specific/linux/piper/default.nix
> @@ -4,15 +4,15 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "piper-${version}";

```suggestion
   pname = "piper";
```
