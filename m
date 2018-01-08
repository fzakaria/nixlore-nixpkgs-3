From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New package WIP: upwork
Date: Mon, 08 Jan 2018 19:22:27 +0000
Message-ID: <30654.c356068447@nixpkgs.nixlore.dev>
In-Reply-To: <30654@nixpkgs.nixlore.dev>
References: <30654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30654#issuecomment-356068447
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, [here's](https://gist.github.com/emmanuelrosa/d74fd1803580cd42d7639b8f7d82f74b) a gist, and [here's](https://github.com/emmanuelrosa/nixpkgs/commits/upwork/pkgs/applications/networking/instant-messengers/upwork/default.nix)` the history of what I did.

I was able to run the app successfully on Ubuntu 14, which is super old. But I noticed that Ubuntu builds some libraries with options that differ from how the same libraries are build on NixOS. For example, on Ubuntu pango includes libthai. I [created](https://github.com/emmanuelrosa/nixpkgs/commits/upwork-libthai) a version of pango with libthai, but that didn't solve the problem.

Good luck, I hope you figure it out. Devs have been asking Upwork to be able to run the app on Linux distros other than the two (old) supported ones. So if this thing can be made to work on Nix, then that means it would work on just about any distro.
