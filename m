From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools.modprobe: fix
Date: Thu, 12 Apr 2018 16:32:01 +0000
Message-ID: <38860.c380866743@nixpkgs.nixlore.dev>
In-Reply-To: <38860@nixpkgs.nixlore.dev>
References: <38860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38860#issuecomment-380866743
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somewhat agree- although there are some binaries where it's not exactly clear if they are truly Linux-only. For instance, all of these only have Linux versions:

- eject
- logger
- modprobe
- mount
- umount
- wall

I think modprobe is the only one that is truly Linux only.
