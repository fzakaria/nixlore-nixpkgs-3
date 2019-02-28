From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua: convert some more packages
Date: Thu, 28 Feb 2019 00:43:55 +0000
Message-ID: <55747.c468089778@nixpkgs.nixlore.dev>
In-Reply-To: <55747@nixpkgs.nixlore.dev>
References: <55747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55747#issuecomment-468089778
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mic92 thanks for proposing
- add isLua53 8071a4803bbeb7297b400518e0bbea1366cbf3ec
- lua5Packages.luuid ee78d0c 
- lua: run postConfigure hook for rock and rockspec 27de7f1 actually fixes a bug so would be top priority to merge
