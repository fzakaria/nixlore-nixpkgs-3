From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmount: init at 1.0.1
Date: Thu, 25 Apr 2019 10:50:56 +0000
Message-ID: <60204.rc278497010@nixpkgs.nixlore.dev>
In-Reply-To: <60204.patch.08e00e63956d@nixpkgs.nixlore.dev>
References: <60204@nixpkgs.nixlore.dev> <60204.patch.08e00e63956d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60204#discussion_r278497010
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname   = "rmount";
> +  version = "1.0.1";
> +  name    = "rmount-${version}";
> +
> +  src = fetchFromGitHub rec {
> +    rev = "v${version}";
> +    owner="Luis-Hebendanz";
> +    repo="rmount";

```
owner = "Luis-Hebendanz";
repo = "rmount";
```
nitpick, but a single space surrounding `=` would be nice please.
