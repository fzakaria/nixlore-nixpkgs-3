From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fontc: 0.6.0 -> 2.0.1, switch to fetchFromGitHub, enable tests, modernize
Date: Mon, 14 Sep 2026 21:41:32 +0000
Message-ID: <561525.rc4009860726@nixpkgs.nixlore.dev>
In-Reply-To: <561525.patch.ec88997637b1@nixpkgs.nixlore.dev>
References: <561525@nixpkgs.nixlore.dev> <561525.patch.ec88997637b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561525#discussion_r4009860726
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260914214132.hWOqcPOEiX1N23yi5tBzu7APo53sGozBReChDXUZYtw@z>

> diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix

**question (non-blocking):** Dual License?

Currently only Apache 2.0 is specified, but upstream documents and Cargo.toml seem to describe MIT / Apache 2.0.

https://github.com/googlefonts/fontc/blob/fontc-v1.0.0/fontc/README.md?plain=1#L5
https://github.com/googlefonts/fontc/blob/fontc-v1.0.0/fontc/Cargo.toml?#L6
