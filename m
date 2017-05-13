From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qt5.qtbase` build failure on darwin
Date: Sat, 13 May 2017 17:37:13 +0000
Message-ID: <25723.c301262848@nixpkgs.nixlore.dev>
In-Reply-To: <25723@nixpkgs.nixlore.dev>
References: <25723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25723#issuecomment-301262848
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MacOS_SDK-10.10 headers come from [`darwin.apple_sdk.sdk`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk/default.nix#L13-L63), using that often results in issues like this.
