From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest AMI doesn't resize root partition to match volume size
Date: Fri, 02 Feb 2018 19:30:07 +0000
Message-ID: <34538.c362682878@nixpkgs.nixlore.dev>
In-Reply-To: <34538@nixpkgs.nixlore.dev>
References: <34538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34538#issuecomment-362682878
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Feb 02 19:21:12 localhost kernel: EXT4-fs (nvme0n1p1): mounted filesystem with ordered data mode. Opts: (null)
Feb 02 19:21:12 localhost stage-1-init: skipping unknown device type /dev/xvd[abcde]*
```

Perhaps to do with the new NVME devices not resizing properly? @edolstra?
