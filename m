From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apr doesn't cross-compile
Date: Thu, 02 Jul 2020 04:45:20 +0000
Message-ID: <67259.c652778301@nixpkgs.nixlore.dev>
In-Reply-To: <67259@nixpkgs.nixlore.dev>
References: <67259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67259#issuecomment-652778301
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible under Nixpkgs flake `github:NixOS/nixpkgs-channels/b3251e04ee470c20f81e75d5a6080ba92dc7ed3f`.

Tries to execute a foreign architecture binary. Gentoo ebuild had a workaround by using the natively-compiled binary in the build process instead - their output is identical.
