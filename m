From: "eri451" <eri451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: import encrypted datasets by default for zfsUnstable
Date: Thu, 12 Sep 2019 06:39:36 +0000
Message-ID: <29426.c530688252@nixpkgs.nixlore.dev>
In-Reply-To: <29426@nixpkgs.nixlore.dev>
References: <29426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29426#issuecomment-530688252
X-GitHub-Login: eri451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the wiki zfs 0.8 aka zfsUnstable is required. How ever the installer comes with 0.7.13. You can update but the kernel module stays in that Version that does not feature encryption. Therefore the errors.
