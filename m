From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: implement `systemd.services.dataPrefix`, add a few example modules using this
Date: Thu, 12 Jun 2014 08:26:34 +0000
Message-ID: <2165.c45842268@nixpkgs.nixlore.dev>
In-Reply-To: <2165@nixpkgs.nixlore.dev>
References: <2165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2165#issuecomment-45842268
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name `dataPrefix` is a little too generic for my taste. I'd suggest calling the option `localStateDir`, which is the name Autoconf uses for this path.
