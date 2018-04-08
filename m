From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can NixOS be easier to install into baremetal?
Date: Sun, 08 Apr 2018 08:46:13 +0000
Message-ID: <38499.c379532449@nixpkgs.nixlore.dev>
In-Reply-To: <38499@nixpkgs.nixlore.dev>
References: <38499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38499#issuecomment-379532449
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The biggest issue is most "normal" people don't know how to parition and setup mounts.

fdisk, gdisk or sgdisk are all difficult to use, nixos-install is easy to use.

The openbsd installer is a good example of a spartan installer that can suggest automatic disk partitions for you.
