From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd & ldc: Fix bootstrap dmd to build with sandboxing of nixUnstable and fix dmd to build on Darwin; Disable check phases of dmd and ldc because of sandboxing problem
Date: Sat, 16 Sep 2017 18:00:23 +0000
Message-ID: <29469.c329985028@nixpkgs.nixlore.dev>
In-Reply-To: <29469@nixpkgs.nixlore.dev>
References: <29469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29469#issuecomment-329985028
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok didn't know that it's just a name inside nixpkgs.
So I was able to create a nix-shell with `nix-shell -p nixUnstable` executed from inside the nixpkgs directory.
Thought that's more complicated.

This way I was able to reproduce the problem.
