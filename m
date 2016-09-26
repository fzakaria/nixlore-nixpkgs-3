From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Mon, 26 Sep 2016 11:54:26 +0000
Message-ID: <10001.c249549689@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-249549689
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really in favor of this switch, and am using networkd with nixos where it's possible already.

One big problem is: **networkd is not suitable for (changing) wifi configuration.** So for mobile devices we will still have to provide a non-networkd path. Imo it would be enough to recommend network-manager for this use case so we can drop most of the scripted stuff..

What do others think about this?
