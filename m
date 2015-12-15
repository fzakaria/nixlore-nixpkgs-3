From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: Do not overwrite existing config files
Date: Tue, 15 Dec 2015 02:59:59 +0000
Message-ID: <11658.c164629309@nixpkgs.nixlore.dev>
In-Reply-To: <11658@nixpkgs.nixlore.dev>
References: <11658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11658#issuecomment-164629309
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anything, it seems like the original module shouldn't be doing any copying into /etc at all, and should be using the `etc` module to manage it declaratively.
