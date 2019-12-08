From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to cpio 2.13 removed `--extract-over-symlinks` option
Date: Sun, 08 Dec 2019 16:55:45 +0000
Message-ID: <74984.c562969045@nixpkgs.nixlore.dev>
In-Reply-To: <74984@nixpkgs.nixlore.dev>
References: <74984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74984#issuecomment-562969045
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see, the use of this option should be dropped.

I guess you have a use case that triggers it. Can you confirm that dropping the `--extract-over-symlink` option works as intended (this option was introduced in the patch to disable the action of the patch).
