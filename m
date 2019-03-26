From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl, pkgsi686Linux, pkgsStatic: fix infinite recursion with overlays
Date: Tue, 26 Mar 2019 08:11:52 +0000
Message-ID: <58246.c476517343@nixpkgs.nixlore.dev>
In-Reply-To: <58246@nixpkgs.nixlore.dev>
References: <58246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58246#issuecomment-476517343
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer ok, I'll do it for 19.03, but also have to backport https://github.com/nixos/nixpkgs/commit/83ae1ffed43f5dc54bcfd58655974293d215df6e
