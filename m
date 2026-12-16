From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beadwork: fix tests on aarch64-linux
Date: Wed, 16 Dec 2026 10:44:41 +0000
Message-ID: <602925.rc4944527942@nixpkgs.nixlore.dev>
In-Reply-To: <602925.patch.c4401c7575e8@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev> <602925.patch.c4401c7575e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925#discussion_r4944527942
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216104441.aY6C0T2yt1mZAI1j3NnYs-c-XByUj8uiU-J-buer6xY@z>

> diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix

buildGoModule already defaults to doCheck = true so this could go.
