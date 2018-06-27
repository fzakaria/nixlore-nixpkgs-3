From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Wed, 27 Jun 2018 07:24:22 +0000
Message-ID: <38991.c400569950@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-400569950
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding both versions is probably fine, building full package set with both `glibc` versions is a costlier proposition with less chances of acceptance. Without it the user experience would still be quite suboptimal.

On the other hand, having to have stable and master branches with the same glibc is also a bit unfortunate…
