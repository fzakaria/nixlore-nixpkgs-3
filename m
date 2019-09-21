From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU segfault when a test VM is interactively started
Date: Sat, 21 Sep 2019 17:06:33 +0000
Message-ID: <69158.c533814127@nixpkgs.nixlore.dev>
In-Reply-To: <69158@nixpkgs.nixlore.dev>
References: <69158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69158#issuecomment-533814127
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running VMs off unstable and 19.09 all week without issues. (host runs unstable)
I believe it's because your host system is on 19.03 and the configuration you've built to run interactively is on 19.09. Though I wouldn't expect this to segfault, I've seen things like this happen before in a similar circumstance.
