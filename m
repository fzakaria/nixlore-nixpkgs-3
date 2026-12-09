From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] liblo: 0.35 -> 0.36
Date: Wed, 09 Dec 2026 17:12:38 +0000
Message-ID: <599679.rc4860566930@nixpkgs.nixlore.dev>
In-Reply-To: <599679.rc4859815348@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev> <599679.rc4859815348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679#discussion_r4860566930
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209171238.gKIr1lqXYtzfa1Fg0WqiHBWVbUQRoFBQjqq3Tp7Cy9U@z>

> diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
> @@ -1,31 +1,40 @@
> [...]
>    meta = {
> -    changelog = "https://liblo.sourceforge.net/NEWS.html";
> -    description = "Lightweight library to handle the sending and receiving of messages according to the Open Sound Control (OSC) protocol";
> -    homepage = "https://sourceforge.net/projects/liblo";
> -    license = lib.licenses.gpl2;
> -    maintainers = [ ];
> -    platforms = with lib.platforms; linux ++ darwin;
> +    description = "Lightweight library for Open Sound Control (OSC)";

Alright, there's no other maintainer and it's descriptive enough.
