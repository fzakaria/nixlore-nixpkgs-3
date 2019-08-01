From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix store on nilfs2 does not work out of the box
Date: Thu, 01 Aug 2019 22:00:00 +0000
Message-ID: <65548.c517473459@nixpkgs.nixlore.dev>
In-Reply-To: <65548@nixpkgs.nixlore.dev>
References: <65548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65548#issuecomment-517473459
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I attempted to add a module for nilfs2. What I can't figure out, is how to make `nilfs_cleanerd` run in a sane way. It should get started by mount, but isn't? Even if started explicitly from `initrd`, that doesn't seem to survive (is that expected?).
