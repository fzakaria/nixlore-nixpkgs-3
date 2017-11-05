From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Sun, 05 Nov 2017 12:35:38 +0000
Message-ID: <31075.c341969882@nixpkgs.nixlore.dev>
In-Reply-To: <31075@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#issuecomment-341969882
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it tells me what I expected to see some libraries belonging to glibc. What do I do with that info? I've tried installing glibc with nix-env in the hope that these libraries will enter ~/.nix-profile/lib and will be used by runescape-launcher but alas I do not seem that lucky today. I can't exactly uninstall glibc on my Arch Linux system to force it to use Nix's glibc.
