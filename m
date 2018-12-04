From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rig: init at 1.11
Date: Tue, 04 Dec 2018 13:53:00 +0000
Message-ID: <51428.rc238669401@nixpkgs.nixlore.dev>
In-Reply-To: <51428.rc238667738@nixpkgs.nixlore.dev>
References: <51428@nixpkgs.nixlore.dev> <51428.rc238667738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51428#discussion_r238669401
X-GitHub-Login: tomberek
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

Where is best? Just use comments? Or is there a more appropriate structured place to put miscellaneous notes?
