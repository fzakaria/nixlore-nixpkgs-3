From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mailman refactor
Date: Thu, 18 Jun 2020 10:40:38 +0000
Message-ID: <86177.c645936065@nixpkgs.nixlore.dev>
In-Reply-To: <86177@nixpkgs.nixlore.dev>
References: <86177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86177#issuecomment-645936065
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't played with this yet but would like to point you to similar mailing list manager we've packaged recently - https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/sympa.nix

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/sympa.nix#L265 defines `mta` option which would be nice here as well (configures `postfix` as well if set). Right bellow are structured attrs you could re-use for the TODO.

Otherwise looking good and thanks for doing this! I've struggled trying to write mailman module when I've started with NixOS.
