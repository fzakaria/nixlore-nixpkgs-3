From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC does not compile on pkgsMusl after the ld.gold change
Date: Mon, 13 Apr 2020 15:20:30 +0000
Message-ID: <84670.c612944757@nixpkgs.nixlore.dev>
In-Reply-To: <84670@nixpkgs.nixlore.dev>
References: <84670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84670#issuecomment-612944757
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, IIRC you can set `CONF_LD_LINKER_OPTS_STAGE2` when invoking ’configure’. The flags you pass should end up in the resulting compiler's ’settings’ file.
