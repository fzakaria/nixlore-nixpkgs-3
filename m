From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: wrong asan dlib reference on darwin
Date: Sat, 06 Jan 2018 12:58:06 +0000
Message-ID: <29611.c355745378@nixpkgs.nixlore.dev>
In-Reply-To: <29611@nixpkgs.nixlore.dev>
References: <29611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29611#issuecomment-355745378
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue confirmed here when trying to run the asan tests of ldc.

System:
macOS 10.13.2 (17C88)

Nix version:
nix-env (Nix) 1.11.16

Nixpkgs version:
18.03pre124071.310ad4345bb

cc @LnL7 @vcunat to ping folks who might know what's going on
