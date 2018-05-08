From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc cross-compilation and ghc-musl: notes, issues encountered, progress
Date: Tue, 08 May 2018 15:27:25 +0000
Message-ID: <37522.c387442312@nixpkgs.nixlore.dev>
In-Reply-To: <37522@nixpkgs.nixlore.dev>
References: <37522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37522#issuecomment-387442312
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we use cross-compiled musl for bootstrapping native one? `--disable-ld-override` didn't work :)
