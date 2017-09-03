From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mmake: init at 1.2.0
Date: Sun, 03 Sep 2017 08:06:59 +0000
Message-ID: <28904.rc136710997@nixpkgs.nixlore.dev>
In-Reply-To: <28904.patch.84c47a32cfe9@nixpkgs.nixlore.dev>
References: <28904@nixpkgs.nixlore.dev> <28904.patch.84c47a32cfe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28904#discussion_r136710997
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mmake/default.nix b/pkgs/tools/misc/mmake/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/tj/mmake;
> +    description = "Mmake is a small program which wraps make to provide additional functionality, such as user-friendly help output, remote includes, and eventually more. It otherwise acts as a pass-through to standard make.";
> +    license = licenses.mit;
> +    platforms = platforms.all;

Do you want to maintain this package?
