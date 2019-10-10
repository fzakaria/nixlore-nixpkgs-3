From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srt-vtt: init at 2019-01-03
Date: Thu, 10 Oct 2019 09:08:05 +0000
Message-ID: <70885.rc333408921@nixpkgs.nixlore.dev>
In-Reply-To: <70885.patch.a0ab2b3072e9@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev> <70885.patch.a0ab2b3072e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885#discussion_r333408921
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "srt-to-vtt-cl";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nwoltman";
> +    repo = "srt-to-vtt-cl";

```suggestion
    repo = pname;
```
