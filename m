From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers should specify exactly what goes into resolve.conf
Date: Fri, 22 Jan 2016 18:51:24 +0000
Message-ID: <12550.c174010463@nixpkgs.nixlore.dev>
In-Reply-To: <12550@nixpkgs.nixlore.dev>
References: <12550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12550#issuecomment-174010463
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm horrified to see the existence of `overrideNameserversScript`, another piece of code that clobbers `/etc/resolv.conf` directly instead of going through `resolvconf`...
