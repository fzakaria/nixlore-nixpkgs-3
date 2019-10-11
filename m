From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srt-vtt: init at 2019-01-03
Date: Fri, 11 Oct 2019 08:28:54 +0000
Message-ID: <70885.rc333881625@nixpkgs.nixlore.dev>
In-Reply-To: <70885.patch.a0ab2b3072e9@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev> <70885.patch.a0ab2b3072e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885#discussion_r333881625
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, which, substituteAll }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "srt-to-vtt-cl";

```suggestion
  pname = "srt-to-vtt-cl-unstable";
```

In case we are using the commit not a stable release.
