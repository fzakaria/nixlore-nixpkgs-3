From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS umount errors during shutdown
Date: Mon, 26 Feb 2018 22:52:26 +0000
Message-ID: <34616.c368680050@nixpkgs.nixlore.dev>
In-Reply-To: <34616@nixpkgs.nixlore.dev>
References: <34616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34616#issuecomment-368680050
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mounting can be disabled using: `fileSystems."/mnt/backup".options = ["noauto"];`
