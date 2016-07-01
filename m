From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-logind: reload when logind.conf changed
Date: Fri, 01 Jul 2016 11:53:10 +0000
Message-ID: <16568.c229927919@nixpkgs.nixlore.dev>
In-Reply-To: <16568@nixpkgs.nixlore.dev>
References: <16568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16568#issuecomment-229927919
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you expand on the motivation? Is this because running `nixos-rebuild switch` doesn't restart `logind` when it should, or because ad-hoc modifications to the conf file don't trigger a restart properly? Sorry if this sounds clueless but I don't actually know what I'm talking about 😄 I just figured I'd try to get more clarity for people who do know what's going on.
