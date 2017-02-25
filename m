From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sha1collisiondetection: init -> unstable-2017-02-21
Date: Sat, 25 Feb 2017 00:33:25 +0000
Message-ID: <23114.rc103061148@nixpkgs.nixlore.dev>
In-Reply-To: <23114.rc102987527@nixpkgs.nixlore.dev>
References: <23114@nixpkgs.nixlore.dev> <23114.rc102987527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23114#discussion_r103061148
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sha1collisiondetection/default.nix b/pkgs/tools/security/sha1collisiondetection/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Library and command line tool to detect SHA-1 collision";
> +    longDescription = ''
> +      This library and command line tool were designed as near drop-in
> +      replacements for common SHA-1 libraries and sha1sum. They will
> +      compute the SHA-1 hash of any given file and additionally will
> +      detect cryptanalytic collision attacks against SHA-1 present in
> +      each file. It is very fast and takes less than twice the amount

So long as we proceed with a realistic mindset and with a view to how this concerns us as downstream packagers.
