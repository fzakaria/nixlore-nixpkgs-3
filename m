From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Sun, 03 Feb 2019 11:19:28 +0000
Message-ID: <45412.c460043063@nixpkgs.nixlore.dev>
In-Reply-To: <45412@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#issuecomment-460043063
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that I had to add a `declarative` option (defaulted to false), in order for it to be backwards compatible (and for people who don't want a declarative config). Minecraft after all has support for setting server settings itself via commands ingame, which is quite useful, which you couldn't use if it was declarative only.
