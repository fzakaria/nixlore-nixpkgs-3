From: "ludwigschwardt" <ludwigschwardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails to compile readline 6.3 on nixos-unstable
Date: Wed, 01 Nov 2017 09:53:25 +0000
Message-ID: <31022.c341057157@nixpkgs.nixlore.dev>
In-Reply-To: <31022@nixpkgs.nixlore.dev>
References: <31022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31022#issuecomment-341057157
X-GitHub-Login: ludwigschwardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That compiler issue sounds like a repeat of [this one](https://github.com/ludwigschwardt/python-gnureadline/issues/44). This has been fixed in the recent gnureadline 6.3.8, as is evident in your original post that reported results for 6.3.8.

If you are specifically targeting a Linux distribution with the standard licenses like NixOS, I would not bother depending on gnureadline. It is really only meant to fix things on more peculiar systems like macOS.
