From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch on LiveCD needs CI
Date: Wed, 18 Nov 2015 13:53:56 +0000
Message-ID: <11091.c157719311@nixpkgs.nixlore.dev>
In-Reply-To: <11091@nixpkgs.nixlore.dev>
References: <11091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11091#issuecomment-157719311
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat In 14.04, I took an CD ISO and ran a nixos-rebuild in order to install/update some things (at the time ZFS was not preloaded on the ISO), change some settings and install things into RAM before installing nixos onto the hard disk.

Right now the usecase is to change the `hostId` and `hostName` from the default in NixOS so I won't get the same `hostId` and `hostName` for all the machines, which is relevant for ZFS. I'm sure there are other usecases too.
