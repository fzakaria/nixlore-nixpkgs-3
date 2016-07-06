From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: don't use shell wrapper for env binary, this breaks shebangs
Date: Wed, 06 Jul 2016 18:33:30 +0000
Message-ID: <16733.c230863410@nixpkgs.nixlore.dev>
In-Reply-To: <16733@nixpkgs.nixlore.dev>
References: <16733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16733#issuecomment-230863410
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `symlink` option seem to work fine on darwin, but I don't really understand why that would break `/bin/echo`
