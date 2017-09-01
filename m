From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages stdenv broken on master and unstable, can't find C++ headers?
Date: Fri, 01 Sep 2017 21:11:19 +0000
Message-ID: <28223.c326684713@nixpkgs.nixlore.dev>
In-Reply-To: <28223@nixpkgs.nixlore.dev>
References: <28223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28223#issuecomment-326684713
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 That would break `llvmPackages.libcxxStdenv` or make it behave incorrectly.
