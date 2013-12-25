From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding IntelliJ IDEA13 Community and Ultimate
Date: Wed, 25 Dec 2013 19:42:01 +0000
Message-ID: <1336.c31204269@nixpkgs.nixlore.dev>
In-Reply-To: <1336@nixpkgs.nixlore.dev>
References: <1336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1336#issuecomment-31204269
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, sources is there just to trick the parser into letting you use it in the argument list.. But no I believe that you are correct in that it is not needed to inline alternate system sources since idea.nix doesn't care about darwin/freebsd/... IDEA's package itself bundles bins for both x64 and x32 linux, and chooses appropriately. The line originates from the Eclipse expressions, which I used as a blueprint to this one.
