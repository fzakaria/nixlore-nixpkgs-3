From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `virsh define ...` looks for qemu in /usr/bin
Date: Sun, 24 Nov 2019 14:04:14 +0000
Message-ID: <74042.c557891611@nixpkgs.nixlore.dev>
In-Reply-To: <74042@nixpkgs.nixlore.dev>
References: <74042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74042#issuecomment-557891611
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the `template.xml` references the qemu path and it's just being generated incorrectly by $TOOL. This isn't a nixpkgs issue.
