From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-configtool: patch paths to fcitx-remote
Date: Tue, 12 Nov 2019 11:27:16 +0000
Message-ID: <73272.c552854192@nixpkgs.nixlore.dev>
In-Reply-To: <73272@nixpkgs.nixlore.dev>
References: <73272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73272#issuecomment-552854192
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica Thanks for submitting this.

Although I'd like some more documentation on why this is needed.  What does the `config.h.in` file look like?  Why does exec_prefix need to be replaced with the path to the fcitx derivation?

Also, is there any way to report this upstream so they can make it easier for us (instead of us having to manually edit the `config.h.in` files)?

What does `fcitx-remote -r` do, and why does `fcitx-remote` need to call it?
