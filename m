From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix libtool issue #18147 by stripping libtool *.la files
Date: Wed, 31 Aug 2016 11:00:20 +0000
Message-ID: <18148.c243730478@nixpkgs.nixlore.dev>
In-Reply-To: <18148@nixpkgs.nixlore.dev>
References: <18148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18148#issuecomment-243730478
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fridh @vcunat  These files do not bring anything. All the package manager and distributions I know including Fedora and Debian remove them.

They are legacy staff  used only by libtool in some specific case that are not relevant with a nix usage.
