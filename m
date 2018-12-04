From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rig: init at 1.11
Date: Tue, 04 Dec 2018 13:48:35 +0000
Message-ID: <51428.rc238667738@nixpkgs.nixlore.dev>
In-Reply-To: <51428.patch.232f76ad2db9@nixpkgs.nixlore.dev>
References: <51428@nixpkgs.nixlore.dev> <51428.patch.232f76ad2db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51428#discussion_r238667738
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rig/default.nix b/pkgs/tools/misc/rig/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    longDescription = ''
> +      RIG (Random Identity Generator) is a free replacement for a shareware
> +      program out there called 'fake'. It generates random, yet real-looking,
> +      personal data. It is useful if you need to feed a name to a Web site,
> +      BBS, or real person, and are too lazy to think of one yourself. Also,
> +      if the Web site/BBS/person you are giving the information to tries to
> +      cross-check the city, state, zip, or area code, it will check out.
> +      Note: diff modified from Debian: Norbert Veber <nveber@debian.org>

This note belongs closer to `patches`. Could you also include the reference to the original patch?
