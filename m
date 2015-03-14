From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update oraclejdk8 package to use patch 40 (latest)
Date: Sat, 14 Mar 2015 12:05:24 +0000
Message-ID: <6778.c80386235@nixpkgs.nixlore.dev>
In-Reply-To: <6778@nixpkgs.nixlore.dev>
References: <6778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6778#issuecomment-80386235
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old hashed were simply encoded in another system. Base-16 or base-32 or whatever; I can never remember which is which. It seems your PR just translates these hashes to hex.
