From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 15:33:47 +0000
Message-ID: <33480.rc160052595@nixpkgs.nixlore.dev>
In-Reply-To: <33480@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#discussion_r160052595
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
> @@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
>      "--with-logpath=/var/log/sudo.log"
>      "--with-iologdir=/var/log/sudo-io"
>      "--with-sendmail=${sendmailPath}"
> +    "--enable-tmpfiles.d=no"

What's the reason for this?
