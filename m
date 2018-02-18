From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages stdenv broken on master and unstable, can't find C++ headers?
Date: Sun, 18 Feb 2018 12:06:57 +0000
Message-ID: <28223.c366511325@nixpkgs.nixlore.dev>
In-Reply-To: <28223@nixpkgs.nixlore.dev>
References: <28223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28223#issuecomment-366511325
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zitrax Maybe you need `clang++` instead of `clang`?
Edit: nevermind, I can also reproduce your issue
