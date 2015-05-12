From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add isGNU and isClang attributes to cc-wrapper
Date: Tue, 12 May 2015 20:56:54 +0000
Message-ID: <7817.c101417241@nixpkgs.nixlore.dev>
In-Reply-To: <7817@nixpkgs.nixlore.dev>
References: <7817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7817#issuecomment-101417241
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, wait, the use of `wrapCC` in `llvm-3.{5,6}/default.nix` will break, no?
