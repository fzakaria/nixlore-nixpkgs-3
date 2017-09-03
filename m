From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install ignores command line flags depending on order
Date: Sun, 03 Sep 2017 12:46:15 +0000
Message-ID: <28913.c326802826@nixpkgs.nixlore.dev>
In-Reply-To: <28913@nixpkgs.nixlore.dev>
References: <28913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28913#issuecomment-326802826
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, then I propose to change to:

`installation not finished; cannot chroot into installation directory $mountDir; did you pass the right --root? Keep in mind that all arguments after --chroot are going to be executed inside the chroot`
