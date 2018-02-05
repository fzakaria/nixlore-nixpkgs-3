From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS umount errors during shutdown
Date: Mon, 05 Feb 2018 12:06:31 +0000
Message-ID: <34616.c363066091@nixpkgs.nixlore.dev>
In-Reply-To: <34616@nixpkgs.nixlore.dev>
References: <34616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34616#issuecomment-363066091
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, me used legacy mountpoints
```
zfs list | grep mysql
ztank/data/mysql          582K  8,31G    25K  legacy
ztank/data/mysql/ibdata   527K  8,31G   527K  legacy
ztank/data/mysql/iblogs  29,5K  8,31G  29,5K  legacy
```
