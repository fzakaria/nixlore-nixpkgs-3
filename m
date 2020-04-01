From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 02:38:24 +0000
Message-ID: <61253.rc401323498@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401323498
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,149 @@
> [...]
> +  version = "2.1.6.4";
> +
> +  # pypi does not contain tests, using github sources instead
> +  src = fetchFromGitHub {
> +    owner = "AlexEMG";
> +    repo = "DeepLabCut";
> +    rev = "v${version}";
> +    sha256 = "sha256:056lbzbixlah2xkimi6lvrhv660jsby933nmwajqs8x5rjkqici1";

```suggestion
    sha256 = "056lbzbixlah2xkimi6lvrhv660jsby933nmwajqs8x5rjkqici1";
```
