From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] aliases: add old aliases for previous Nixpkgs version
Date: Fri, 15 Jun 2018 07:39:05 +0000
Message-ID: <42061.c397539859@nixpkgs.nixlore.dev>
In-Reply-To: <42061@nixpkgs.nixlore.dev>
References: <42061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42061#issuecomment-397539859
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could move this under a new `nixos-releases` top level attribute, and this should fix the evaluation error reported by the bot.
