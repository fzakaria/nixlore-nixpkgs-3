From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add support for memtest86 EFI app
Date: Mon, 06 May 2019 08:55:21 +0000
Message-ID: <61036.c489552250@nixpkgs.nixlore.dev>
In-Reply-To: <61036@nixpkgs.nixlore.dev>
References: <61036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61036#issuecomment-489552250
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @c0bw3b @JohnAZoidberg and @Lassulus since they all did reviews of #60967.

--------------------------------------------------------------------------------------

Also, on https://github.com/cdepillabout/nixpkgs/commit/8c85e24aa65c69d647637f02b01eb6f97d11378c#commitcomment-33415487 @JohnAZoidberg suggested that it would be nice if there was a general NixOS module to install arbitrary EFI apps.

I think this would be a great idea, but it is somewhat out of scope for this PR.  Ideally this PR (#61036) would get merged in, and then someone would send a PR adding a general module to install arbitrary EFI apps.  Once that gets merged in, I'll send a follow-up PR adapting memtest86 to use it.
