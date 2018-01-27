From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Sat, 27 Jan 2018 14:08:30 +0000
Message-ID: <30429.c360987146@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-360987146
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for my future self or anyone willing to take on; 
1/ there is actually no flag to disable gnupg doc so either add makeinfo dependency or patch Makefile.
2/ The generation of binding requires a swap in pip build order but possibly also in install order (not considered by upstream) thus such a patch might ne necessary (and upstreamed hopefully) https://github.com/teto/gpgme/commit/35c3d94d0b4395d36b37c20b65a2a0d98e69d0f7/35c3d94d0b4395d36b37c20b65a2a0d98e69d0f7
