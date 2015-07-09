From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add phantomjs2
Date: Thu, 09 Jul 2015 22:21:45 +0000
Message-ID: <8683.c120164352@nixpkgs.nixlore.dev>
In-Reply-To: <8683@nixpkgs.nixlore.dev>
References: <8683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8683#issuecomment-120164352
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, you have probably chroot builds disabled. Try setting `nix.useChroot = true;` in your configuration.nix
