From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build ghc-7.10.1 using ghc-7.4.2-binary
Date: Tue, 09 Jun 2015 12:48:32 +0000
Message-ID: <8244.c110346593@nixpkgs.nixlore.dev>
In-Reply-To: <8244@nixpkgs.nixlore.dev>
References: <8244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8244#issuecomment-110346593
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by https://github.com/NixOS/nixpkgs/issues/7810. The fix has been in `master` for a while and will reach the `nixos-unstable` channel soon.
