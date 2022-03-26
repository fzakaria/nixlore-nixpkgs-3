From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sat, 26 Mar 2022 08:30:01 +0000
Message-ID: <72970.c1079639927@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1079639927
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/boot itself is an ef00 partition with a fat filesystem, but root is multi-device bcachefs, encrypted too.
