From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybase file system (KBFS) not working?
Date: Thu, 02 Feb 2017 20:02:00 +0000
Message-ID: <22375.c277066664@nixpkgs.nixlore.dev>
In-Reply-To: <22375@nixpkgs.nixlore.dev>
References: <22375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22375#issuecomment-277066664
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, installing a package has no effect on "global" things like filesystems showing up. If your user "installs" a package, that doesn't do anything to other users, for example. An installation is a symlink into your profile.

To make something like keybase filesystem work in NixOS, I'd expect there to be a NixOS module for it. I don't know if there is one.
