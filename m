From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Sat, 11 Nov 2017 14:51:19 +0000
Message-ID: <31094.c343670407@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-343670407
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Please check https://github.com/NixOS/nixpkgs/pull/31094/commits/60b3cd5f857d327f43c1c9519c5f712955a6820e. It should fix closure size problems for all `python3.withPackages` uses, not just this one. And yes, I might open a separate PR if necessary.
