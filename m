From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Please test if you use PPP: Update to 2.4.7.
Date: Wed, 11 Feb 2015 17:38:23 +0000
Message-ID: <6224.c73925932@nixpkgs.nixlore.dev>
In-Reply-To: <6224@nixpkgs.nixlore.dev>
References: <6224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6224#issuecomment-73925932
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest travis failure is from a failure to download `/nix/store/smfa1p5bfixp8j0x60l13shlz0sa1hd2-pptp-1.7.2.tar.gz`, which should be unrelated to this pull request. Note: I can download that file just fine with `nix-prefetch-url`, so I didn't file a bug.
