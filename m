From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_4_14: fix iwlwifi fw reset
Date: Wed, 15 Nov 2017 03:51:34 +0000
Message-ID: <31678.c344478110@nixpkgs.nixlore.dev>
In-Reply-To: <31678@nixpkgs.nixlore.dev>
References: <31678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31678#issuecomment-344478110
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should define the patch in `pkgs/os-specific/linux/kernel/patches.nix` and refer to it from `all-packages.nix` by name.
