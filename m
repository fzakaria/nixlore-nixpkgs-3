From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split up and refactor some NixOS tests
Date: Tue, 01 Mar 2016 10:57:45 +0000
Message-ID: <13585.c190665011@nixpkgs.nixlore.dev>
In-Reply-To: <13585@nixpkgs.nixlore.dev>
References: <13585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13585#issuecomment-190665011
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that cleans things up quite a bit! Just one aesthetics note, the boot tests could now be renamed from `boot.bootBiosCdrom` to `boot.biosCdrom` in https://github.com/aszlig/nixpkgs/blob/nixos-tests-splitup/nixos/tests/boot.nix#L33. That makes them more consistent with the other tests.
