From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcache userspace is installed unconditionally
Date: Mon, 26 Sep 2016 13:20:02 +0000
Message-ID: <18369.c249567167@nixpkgs.nixlore.dev>
In-Reply-To: <18369@nixpkgs.nixlore.dev>
References: <18369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18369#issuecomment-249567167
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like `bcache-tools` to be added to `systemPackages` only if there is a filesystem using it, similar to how the `nixos/modules/tasks/filesystems/btrfs.nix`module works for `btrfs-progs`.
