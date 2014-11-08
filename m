From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Updates qgis and dependencies
Date: Sat, 08 Nov 2014 23:27:25 +0000
Message-ID: <4898.c62283164@nixpkgs.nixlore.dev>
In-Reply-To: <4898@nixpkgs.nixlore.dev>
References: <4898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4898#issuecomment-62283164
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I missed the ML thread. My bad. See https://github.com/michelk/nixpkgs/commit/2097a72f8e6ed3f4ef2f16bd09f2643b61285975

I’ve also observed the first problem (libpng version) and noticed that:
1. it is already present in master;
2. the program seems to work correctly despite this issue.

Concerning Travis failures:
-  grass is broken in master (I don’t understand the derivation);
-  merkaartor sources cannot be fetched (http://merkaartor.be/ is down).
