From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] liblo: 0.35 -> 0.36
Date: Wed, 09 Dec 2026 16:22:38 +0000
Message-ID: <599679.rc4859815348@nixpkgs.nixlore.dev>
In-Reply-To: <599679.patch.9c60043bb52c@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev> <599679.patch.9c60043bb52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679#discussion_r4859815348
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209162238.rFTJJzwQSeaM6fJo8JDV53qVltdny-7U2ysd6ZSOh3s@z>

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

Nit: You changed the description, despite it still not matching any summary I can find on any of the project website or the github summary. Was there a reason it wasn't copied?
