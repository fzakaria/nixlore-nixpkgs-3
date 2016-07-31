From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-artwork: make the standard nixos grub background default
Date: Sun, 31 Jul 2016 16:06:11 +0000
Message-ID: <17405.c236438554@nixpkgs.nixlore.dev>
In-Reply-To: <17405@nixpkgs.nixlore.dev>
References: <17405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17405#issuecomment-236438554
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My intention is to have a single option that sets a background image which will then carry all the way through grub/systemd -> plymouth -> sddm -> kde for consistency. 

I'll add in the setting you requested.

Any thoughts on simply patching the provided themes instead of having a proper fork of them?
