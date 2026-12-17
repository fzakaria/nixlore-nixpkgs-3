From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] orbiscreen: init at 0.53.3
Date: Thu, 17 Dec 2026 22:15:01 +0000
Message-ID: <603919.rc4969978935@nixpkgs.nixlore.dev>
In-Reply-To: <603919.patch.7891673d4d7c@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev> <603919.patch.7891673d4d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919#discussion_r4969978935
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbiscreen/Cargo.lock b/pkgs/by-name/or/orbiscreen/Cargo.lock

Is the upstream lockfile insufficient for whatever reason? Committing lockfiles into Nixpkgs itself is very frowned upon when avoidable, as they contribute significantly to the size of the tarball.
