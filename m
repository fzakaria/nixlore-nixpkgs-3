From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Linode
Date: Sun, 09 Oct 2016 05:31:19 +0000
Message-ID: <13177.c252465902@nixpkgs.nixlore.dev>
In-Reply-To: <13177@nixpkgs.nixlore.dev>
References: <13177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13177#issuecomment-252465902
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a [draft](https://gist.github.com/nixy/e964240d301e0db513463f11bbb22d26) done and I am working on making some improvements to the NixOS experience on Linode as a whole.

In particular all of Linode's tools don't support partitioned disks, as they exclusively use partitionless disks. NixOS currently doesn't support this, but #19379 once merged will allow NixOS to be installed on a partitionless disk. This will let all of Linode's tools such as backups and password resets work with NixOS.

I am also considering making a script to automate the process and provide a "basic" configuration automatically. That would be a installation of NixOS with the normal Linode tools, that is sshd with root access allowed and some other goodies.

This should make using NixOS on Linode much more pleasant. But, this means the guide is a little meaty. I think it might be a bit too large for the NixOS manual directly. Is it possible to break the manual into pages and link to those pages? This will allow the documentation to go more in depth about particular areas and provide examples/walkthroughs without making the manual unreadable.
