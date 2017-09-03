From: "gabesoft" <gabesoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mmake: init at 1.2.0
Date: Sun, 03 Sep 2017 15:17:17 +0000
Message-ID: <28904.rc136719086@nixpkgs.nixlore.dev>
In-Reply-To: <28904.rc136710997@nixpkgs.nixlore.dev>
References: <28904@nixpkgs.nixlore.dev> <28904.rc136710997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28904#discussion_r136719086
X-GitHub-Login: gabesoft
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

Sure.  I added myself to maintainers.
