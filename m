From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod-debian-aliases: init at 21-1
Date: Sun, 13 Sep 2015 09:00:12 +0000
Message-ID: <9669.c139853501@nixpkgs.nixlore.dev>
In-Reply-To: <9669@nixpkgs.nixlore.dev>
References: <9669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9669#issuecomment-139853501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to only add the file to initrd and not to regular `/etc/`. Is that intentional? (I don't know much about kernel module stuff.)
