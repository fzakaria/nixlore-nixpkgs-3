From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp3cat init at 0.5
Date: Sat, 11 May 2019 20:38:36 +0000
Message-ID: <61107.rc283110792@nixpkgs.nixlore.dev>
In-Reply-To: <61107.patch.9e9996ad1a4f@nixpkgs.nixlore.dev>
References: <61107@nixpkgs.nixlore.dev> <61107.patch.9e9996ad1a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61107#discussion_r283110792
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mp3cat/default.nix b/pkgs/tools/audio/mp3cat/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "install_bin"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A command line program which concatenates MP3 files";
> +    longDescription = ''
> +      A command line program which concatenates MP3 files, mp3cat
> +      only outputs MP3 frames with valid headers, even if there is extra gargage

```suggestion
      only outputs MP3 frames with valid headers, even if there is extra garbage
```
