From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub from release-19.09 fails to load on Dell XPS 7390 Developer Edition; grub from master works
Date: Sun, 01 Dec 2019 11:34:47 +0000
Message-ID: <72936.c560096184@nixpkgs.nixlore.dev>
In-Reply-To: <72936@nixpkgs.nixlore.dev>
References: <72936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72936#issuecomment-560096184
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue. My workaround was to format the drive with archlinux (since mkfs.ext4 was broken on the 20.03-pre iso) and to install 19.09 by switching the channel while installing from the 20.03-pre.iso...

Although I have not had success to start the x server afterwards. 😦
