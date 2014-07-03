From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS crashes with two GPT swap parts with same name
Date: Thu, 03 Jul 2014 10:51:23 +0000
Message-ID: <3140.c47892247@nixpkgs.nixlore.dev>
In-Reply-To: <3140@nixpkgs.nixlore.dev>
References: <3140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3140#issuecomment-47892247
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't answer your question, but how did you manage to keep `/dev/md0`? On my other issue https://github.com/NixOS/nixpkgs/issues/3125 the md0 always turned into md127 after `nixos-install && reboot`.
