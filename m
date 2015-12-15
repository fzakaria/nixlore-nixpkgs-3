From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: Do not overwrite existing config files
Date: Tue, 15 Dec 2015 02:59:19 +0000
Message-ID: <11658.c164629196@nixpkgs.nixlore.dev>
In-Reply-To: <11658@nixpkgs.nixlore.dev>
References: <11658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11658#issuecomment-164629196
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought NixOS was all about not making custom edits to /etc, and in general actively disallowing them (since they're often just symlinks into a read-only filesystem). As soon as you start editing files outside of the NixOS config mechanism, you lose the ability to roll back sensibly and various other nice things.
