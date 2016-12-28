From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use cmake without curl to bootstrap clang
Date: Wed, 28 Dec 2016 23:46:25 +0000
Message-ID: <21099.c269559902@nixpkgs.nixlore.dev>
In-Reply-To: <21099@nixpkgs.nixlore.dev>
References: <21099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21099#issuecomment-269559902
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will just build cmake, statically linked against a vendored version of curl. But I have no idea if that's even important.
