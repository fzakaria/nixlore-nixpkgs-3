From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 23 Sep 2019 21:55:04 +0000
Message-ID: <66601.c534300650@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-534300650
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like that's a dependency for render offload since looking at prime sync it works fine without libdrm. Anyway, try the current commit, working for me. Thanks for the work debugging it.
