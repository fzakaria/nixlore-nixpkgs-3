From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes meson for systemd-boot AArch64 cross-build
Date: Mon, 27 May 2019 13:20:27 +0000
Message-ID: <61847.c496210882@nixpkgs.nixlore.dev>
In-Reply-To: <61847@nixpkgs.nixlore.dev>
References: <61847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61847#issuecomment-496210882
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's to avoid the rebuild. Though in practice the meson changes could go in. I think it could even go in to master since it should be a no-op for native builds. So, I guess I leave that to @andir depending on how he wants to proceed.
