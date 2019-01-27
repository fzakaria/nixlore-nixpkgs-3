From: "evhan" <evhan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix egg installation by preserving compiled libdir
Date: Sun, 27 Jan 2019 00:53:22 +0000
Message-ID: <54109.c457879301@nixpkgs.nixlore.dev>
In-Reply-To: <54109@nixpkgs.nixlore.dev>
References: <54109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54109#issuecomment-457879301
X-GitHub-Login: evhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. I'd also expect calling it directly to work the same way, and I think it probably is.

I haven't seen that error, but I'm not on NixOS and my `/nix/store` isn't read-only, so I wouldn't expect to. I guess because the store isn't writable on NixOS then this issue applies only to non-NixOS platforms.
