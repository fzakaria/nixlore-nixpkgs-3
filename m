From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 23:29:09 +0000
Message-ID: <595697.rc4970710454@nixpkgs.nixlore.dev>
In-Reply-To: <595697.rc4970394391@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.rc4970394391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4970710454
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217232909.J8matrfvAAx33IiLu39HfDumsIua7HjFdEa6jQUOvIo@z>

> diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix

It's a separate `cargo run` for the manifest generator, so `cargoBuildFlags` doesn't apply to it. I dropped `--release` since the generator isn't installed.
