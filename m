From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move stdenvCross and customStdenv to pkgs/stdenv
Date: Wed, 02 Nov 2016 22:47:42 +0000
Message-ID: <20108.c258022926@nixpkgs.nixlore.dev>
In-Reply-To: <20108@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108#issuecomment-258022926
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson so while you definitely want to rebase on this, you probably also should rebase on top of #15043`^` (i.e. all but the last commit, subsuming this), and furthermore also take a look at @vcunat's stdenv which I linked earlier. Lot of indirection there sorry :/.

To make all that less of a pain I rebased my bitrotted rebase of vcunat's stdenv on `#15043^`: https://github.com/Ericson2314/nixpkgs/tree/vcunat-cross-stdenv .  For context, @vcunat's original branch is https://github.com/vcunat/nixpkgs/tree/v/cross-native-rework .
