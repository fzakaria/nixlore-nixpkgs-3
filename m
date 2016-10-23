From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-zoom: init at 4.1.0
Date: Sun, 23 Oct 2016 18:44:32 +0000
Message-ID: <19799.rc84601564@nixpkgs.nixlore.dev>
In-Reply-To: <19799.rc84596631@nixpkgs.nixlore.dev>
References: <19799@nixpkgs.nixlore.dev> <19799.rc84596631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19799#discussion_r84601564
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ruby-zoom/default.nix b/pkgs/tools/text/ruby-zoom/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  lockfile = ./Gemfile.lock;
> +  gemset = ./gemset.nix;
> +
> +  meta = with lib; {
> +    description = "Quickly open CLI search results in your favorite editor!";
> +    homepage    = https://gitlab.com/mjwhitta/zoom;
> +    license     = with licenses; gpl3;
> +    platforms   = platforms.unix;

This is how it usually works. I do not how passing dependencies to rubygems works in nixos.
