From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: init at 2.1.1
Date: Sat, 22 Oct 2016 15:19:18 +0000
Message-ID: <19528.c255534284@nixpkgs.nixlore.dev>
In-Reply-To: <19528@nixpkgs.nixlore.dev>
References: <19528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19528#issuecomment-255534284
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 2.1.2.

@grahamc Here is [a gist](https://gist.github.com/schneefux/f1f945426fc37234067437eab61864c1) with a simple `configuration.nix` and installation instructions.
The configuration files are changed every update, so one needs to copy `/app/config/*.yml` to `$WALLABAG_DATA`.
