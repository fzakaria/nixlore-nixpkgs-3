From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: import encrypted datasets by default for zfsUnstable
Date: Thu, 12 Sep 2019 07:48:26 +0000
Message-ID: <29426.c530708764@nixpkgs.nixlore.dev>
In-Reply-To: <29426@nixpkgs.nixlore.dev>
References: <29426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29426#issuecomment-530708764
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaykru it will work with nixos unstable or if you build your own zfs installer with zfsUnstable enabled: https://github.com/Mic92/dotfiles/blob/1606c820b82353dbf06884cac5a127e1f92479a5/nixos/images/install-iso.nix#L16
https://github.com/Mic92/dotfiles/blob/master/nixos/images/zfs.nix#L2
