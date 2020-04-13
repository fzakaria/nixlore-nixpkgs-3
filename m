From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig crashes with segmentation fault
Date: Mon, 13 Apr 2020 03:13:37 +0000
Message-ID: <32485.c612729334@nixpkgs.nixlore.dev>
In-Reply-To: <32485@nixpkgs.nixlore.dev>
References: <32485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32485#issuecomment-612729334
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed after I upgraded from NixOS 18.03 to 20.03.

`programs.sysdig.enable = true;` works for me now.

I still get segfaults on some sysdig functionality, but not at startup.
