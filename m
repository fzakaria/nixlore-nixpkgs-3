From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rust pkg-config patch script had hard-coded /nix/store
Date: Tue, 12 Jan 2016 16:43:23 +0000
Message-ID: <12337.c170969975@nixpkgs.nixlore.dev>
In-Reply-To: <12337@nixpkgs.nixlore.dev>
References: <12337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12337#issuecomment-170969975
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. I assume you've tested this, right?

Could you change your commit message to match the format specified in CONTRIBUTING, e.g. something like `buildRustPackage.pkg-config: don't hardcode /nix/store, use $NIX_STORE`? I will merge this soon afterwards.
