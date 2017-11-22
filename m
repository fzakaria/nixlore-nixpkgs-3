From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: Use hard- instead of symbol-linking
Date: Wed, 22 Nov 2017 08:09:57 +0000
Message-ID: <31560.c346273700@nixpkgs.nixlore.dev>
In-Reply-To: <31560@nixpkgs.nixlore.dev>
References: <31560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31560#issuecomment-346273700
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What software? What error?

The standard library of the D programming language called Phobos.
I already patched it to not follow symlinks (see https://github.com/ThomasMader/nixpkgs/commit/6e15600b065dfae9c30d6a946ed84b2ba7a334a4#diff-9da5b94b5c73489302d04c387fbbf0c9R91) but wanted to make sure that tzdata has a standard layout before going upstream.
In Commit https://github.com/NixOS/nixpkgs/commit/1f2228cdc10807ed3b7ee0888b5cc8b6800e87b3 is mentioned though that other distributions are using symlinking too.
If that is true this PR can be closed.
