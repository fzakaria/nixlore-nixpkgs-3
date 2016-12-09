From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.crashDump.enable = true; broken
Date: Fri, 09 Dec 2016 03:51:07 +0000
Message-ID: <20796.c265927016@nixpkgs.nixlore.dev>
In-Reply-To: <20796@nixpkgs.nixlore.dev>
References: <20796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20796#issuecomment-265927016
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like all kexectools needs is ``hardeningDisable = [ "all" ];`` and its fixed, anybody think it should be more fine-grained, or should i just PR with all hardening off
