From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam can't find 32-bit libraries
Date: Wed, 08 Nov 2017 14:32:56 +0000
Message-ID: <31384.c342834869@nixpkgs.nixlore.dev>
In-Reply-To: <31384@nixpkgs.nixlore.dev>
References: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384#issuecomment-342834869
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is. Just enable public beta to break Steam. To recover, delete `~/.local/share/Steam/package/beta`.

It also seems to be broken for Solus: solus-project/linux-steam-integration#29
Solus maintainers have already fixed that in unstable: https://dev.solus-project.com/R2962:25ae74046546a8d544ab67df5f68fcd83a0a1b32
