From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs: fix perl commands
Date: Wed, 03 Aug 2022 14:10:10 +0000
Message-ID: <77996.c1204002831@nixpkgs.nixlore.dev>
In-Reply-To: <77996@nixpkgs.nixlore.dev>
References: <77996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77996#issuecomment-1204002831
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a version update for libguestfs which addresses the issue with the Perl bindings: #185015. Note that as of [libguestfs 1.46](https://github.com/libguestfs/libguestfs/blob/ab2d624f46b6cb69a332f513ea32a1f7c9170ca5/docs/guestfs-release-notes-1.46.pod), many of the CLI tools (including virt-filesystems) have moved to the new [guestfs-tools](https://github.com/rwmjones/guestfs-tools) project. That one is not yet packaged for NixOS, but I'm giving it a stab right now (#185029).
