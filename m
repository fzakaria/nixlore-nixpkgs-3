From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3e: 2019-11-29 -> 2020-01-23
Date: Thu, 13 Feb 2020 17:15:39 +0000
Message-ID: <79999.c585868837@nixpkgs.nixlore.dev>
In-Reply-To: <79999@nixpkgs.nixlore.dev>
References: <79999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79999#issuecomment-585868837
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, do you mind adding:
```
  meta = {
    ...
   badPlatforms = [ lib.platforms.aarch64 ];
```
to prevent hydra trying to build this
