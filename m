From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNimPackage, buildNimSbom: use lib.extendMkDerivation
Date: Tue, 15 Dec 2026 19:59:09 +0000
Message-ID: <561257.rc4935893540@nixpkgs.nixlore.dev>
In-Reply-To: <561257.rc4913549101@nixpkgs.nixlore.dev>
References: <561257@nixpkgs.nixlore.dev> <561257.rc4913549101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561257#discussion_r4935893540
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix

I second @Guelakais comment https://github.com/NixOS/nixpkgs/pull/561257#pullrequestreview-6351546383

Given the complexity of `buildNim*`'s original implementation, adding test cases before and with this change helps reviewers grasp the behaviours of these build helpers.
