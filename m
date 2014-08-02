From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot from USB fails on MacBook5,1
Date: Sat, 02 Aug 2014 09:48:27 +0000
Message-ID: <3431.c50958850@nixpkgs.nixlore.dev>
In-Reply-To: <3431@nixpkgs.nixlore.dev>
References: <3431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3431#issuecomment-50958850
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, is "NIXOS_14.04" the same as the root entry in loader/entries/nixos-livecd.conf? Otherwise I wonder if there's a problem booting from that filesystem type. Perhaps you could try with ext4 or vfat instead?
