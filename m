From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg programs missing from "command-not-found"
Date: Sat, 27 Aug 2016 21:30:11 +0000
Message-ID: <11996.c242941946@nixpkgs.nixlore.dev>
In-Reply-To: <11996@nixpkgs.nixlore.dev>
References: <11996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11996#issuecomment-242941946
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xclock` is in command-not-found on NixOS 16.09pre as of today (8512747ca5120a4cf6cd41ad9e049866e37a351c). But `xeyes` is not. Both packages have `meta.platforms = unix` in the .nix file.

Searching for "xeyes" or "xclock" jobs on hydra gives no result. Not sure why even `xclock` is built by hydra then...
