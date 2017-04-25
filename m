From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Tue, 25 Apr 2017 21:13:39 +0000
Message-ID: <25197.c297166816@nixpkgs.nixlore.dev>
In-Reply-To: <25197@nixpkgs.nixlore.dev>
References: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297166816
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb thanks for all the tests. What do you think I should do? I'm tempted to merge this PR as it is if it works, then maybe let @colemickens or some other Azure expert deal with the the qemu and `qemu-img` parameter details. Seems unfortunate that it's so picky about sizes 😦
