From: "pille" <pille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iso-image: add loopback.cfg support to boot iso from grub
Date: Tue, 24 Sep 2019 15:55:54 +0000
Message-ID: <69214.c534624775@nixpkgs.nixlore.dev>
In-Reply-To: <69214@nixpkgs.nixlore.dev>
References: <69214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69214#issuecomment-534624775
X-GitHub-Login: pille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not really. other distros implement waiting with some kind of polling:
```sh
    for trial_number in 1 2 3; do
       	[ $trial_number -gt 1 ] && sleep 3
        ...
```
