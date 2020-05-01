From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 01 May 2020 12:13:56 +0000
Message-ID: <86376.c622363905@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-622363905
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c00w impressive work, thanks a lot for tackling this!

I like @Mic92's suggestion's w.r.t. composability and deprecation notice via `lib.warn`, but apart from that (and updating doc/languages-frameworks/go.xml), we should merge this, and handle `deps.nix` in a follow-up PR.
