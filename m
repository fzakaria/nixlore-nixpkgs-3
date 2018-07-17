From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox guest additions build failure with linuxPackages_latest
Date: Tue, 17 Jul 2018 16:48:03 +0000
Message-ID: <41360.c405650251@nixpkgs.nixlore.dev>
In-Reply-To: <41360@nixpkgs.nixlore.dev>
References: <41360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41360#issuecomment-405650251
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtualbox 5.2.14 guest additions build with kernel 4.17 on master, see #43659. 
I'll try to backport 5.2.14 to 18.03  and see if it solves this. 
cc @flokli
