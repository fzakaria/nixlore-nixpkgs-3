From: "shadow-x78" <shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orbiscreen: init at 0.53.4
Date: Thu, 17 Dec 2026 23:05:03 +0000
Message-ID: <603919.rc4970489711@nixpkgs.nixlore.dev>
In-Reply-To: <603919.rc4969978935@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev> <603919.rc4969978935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919#discussion_r4970489711
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbiscreen/Cargo.lock b/pkgs/by-name/or/orbiscreen/Cargo.lock

Removed the committed Cargo.lock; the derivation now uses cargoHash instead. The duplicate lockfile is gone from this PR and from the upstream packaging folder.
