From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: limit size of systemd journal to 256M by default
Date: Thu, 08 May 2014 23:04:30 +0000
Message-ID: <2539.c42616969@nixpkgs.nixlore.dev>
In-Reply-To: <2539@nixpkgs.nixlore.dev>
References: <2539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2539#issuecomment-42616969
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not seeing that (on ext4). Even after `echo 3 > /proc/sys/vm/drop_caches`, `journalctl -n` returns almost instantly.
