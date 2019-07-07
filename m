From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Sun, 07 Jul 2019 17:15:50 +0000
Message-ID: <63863.c509016277@nixpkgs.nixlore.dev>
In-Reply-To: <63863@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#issuecomment-509016277
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance for a NixOS test?

I also think it's a good idea, so I'll find myself a Perl tutorial and see what I can do.

Also, I've decided that it would be better to have `service.yggdrasil.config` be a Nix attribute set, and then use `builtins.toJSON` to convert it into a config file for yggdrasil, so I'll be making that change as well unless anyone objects.
