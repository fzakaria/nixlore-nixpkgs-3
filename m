From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 22:55:06 +0000
Message-ID: <595697.rc4970394391@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.3e09031ceec2@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.3e09031ceec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4970394391
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217225506.j2nG0Wnv3nsbLv9BqK9B254crFtK51IvpfuTvO0H09U@z>

> diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix

WTF? Why aren't the `prebuild` Cargo flags included in the `cargoBuildFlags` list? Not to mention that `--release` is the default for `buildRustPackage` anyway.
