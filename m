From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tup: Let tup passthrough NIX_* env vars
Date: Mon, 29 Apr 2019 16:38:38 +0000
Message-ID: <60016.c487652380@nixpkgs.nixlore.dev>
In-Reply-To: <60016@nixpkgs.nixlore.dev>
References: <60016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60016#issuecomment-487652380
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, you can use `NIX_CC_WRAPPER_${stdenv.cc.infixSalt}_TARGET_HOST` for it to be platform-agnostic.
