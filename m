From: "zeroware" <zeroware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyp: Fix sandboxed build on stdenvDarwinPure
Date: Tue, 03 Nov 2015 08:17:10 +0000
Message-ID: <10140.c153285096@nixpkgs.nixlore.dev>
In-Reply-To: <10140@nixpkgs.nixlore.dev>
References: <10140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10140#issuecomment-153285096
X-GitHub-Login: zeroware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging and the problem is that node-gyp bundle it's own version of gyp which is not nix-compatible. Anyway this is unrelated to this issue , I will create a new one.
