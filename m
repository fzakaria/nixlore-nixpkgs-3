From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: lib: Add utility to define help-annotated attrsets
Date: Thu, 05 Sep 2019 02:44:47 +0000
Message-ID: <68126.c528172176@nixpkgs.nixlore.dev>
In-Reply-To: <68126@nixpkgs.nixlore.dev>
References: <68126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68126#issuecomment-528172176
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As already indicated on IRC, I don't think this fits in nixpkgs and I'd rather see this in something like [NUR](https://github.com/nix-community/NUR) or [Flakes](https://github.com/NixOS/rfcs/pull/49) in the future. I think nixpkgs' lib should mainly be reserved for things used in nixpkgs itself.

While I did previously [mention](https://github.com/NixOS/nixpkgs/pull/63871#pullrequestreview-255838541) how I wouldn't mind nixpkgs being used as a standard library, I think this function is a bit too non-standard for this.

Nixpkgs is also already a too big centralized piece of bloat, adding random functions to it wouldn't help with that. I wouldn't want nixpkgs to become a dumping ground for all kind of unrelated functionality.
