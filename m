From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badPath: resolve path before check
Date: Tue, 26 Jul 2016 09:31:33 +0000
Message-ID: <17132.c235214920@nixpkgs.nixlore.dev>
In-Reply-To: <17132@nixpkgs.nixlore.dev>
References: <17132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17132#issuecomment-235214920
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I agree. Though, I don't see any obvious way to fix this. Would resolving both `$p` and `$NIX_STORE` prior to comparison do the thing?
