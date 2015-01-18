From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enables /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 19:15:39 +0000
Message-ID: <5825.c70421161@nixpkgs.nixlore.dev>
In-Reply-To: <5825@nixpkgs.nixlore.dev>
References: <5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5825#issuecomment-70421161
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I already wrote it here https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70404577

But generally speaking -> anything that I need to quickly put there if I'm in lack of time to develop .nix service modules. 
For example, I've migrated my mail server from Debian to NixOS and I wanted to ensure that it will be "more" available in case if the VPS provider reboots the VPS due to maintenance or whatsoever. To make it "more" available I really needed to put `opendkim` into the `/etc/rc.local` file.
