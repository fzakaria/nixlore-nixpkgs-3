From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Mon, 11 Mar 2019 08:06:32 +0000
Message-ID: <56922.c471440701@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-471440701
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes might be (mostly) backward compatible even, if we only support the basic config options now &ndash; those that don't affect the configuration file.  But anyway, I don't expect people will massively start to use the new service, so 100% compatibility doesn't seem too important.
