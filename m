From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_3_16_14: fix OS X build by passing deployment version
Date: Thu, 22 Jun 2017 20:26:35 +0000
Message-ID: <26772.c310492976@nixpkgs.nixlore.dev>
In-Reply-To: <26772@nixpkgs.nixlore.dev>
References: <26772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26772#issuecomment-310492976
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails to build without Xcode, probably just needs the [no-xcode.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/v8/default.nix#L130)
