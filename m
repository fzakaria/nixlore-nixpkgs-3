From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Fri, 06 Sep 2019 15:50:02 +0000
Message-ID: <63720.c528909270@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-528909270
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just noticed that the `nixos/modules/installer/cd-dvd/sd-image-aarch64.nix` file in the nixpkgs repo also has the `cma=32M` parameter (in both `master` and `release-19.03` branches), which most likely will result in the problem I mentioned in my previous comment...
