From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: Ask for admin privileges
Date: Sun, 17 Feb 2019 07:14:34 +0000
Message-ID: <55802.c464424446@nixpkgs.nixlore.dev>
In-Reply-To: <55802@nixpkgs.nixlore.dev>
References: <55802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55802#issuecomment-464424446
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I commonly build my system without root privileges with `nixos-rebuild build`, and then I use `boot` or `switch` with `sudo`.  Adding `--upgrade` would also require `sudo`.
