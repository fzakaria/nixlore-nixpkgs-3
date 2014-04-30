From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EFI System Partition Automount hangs
Date: Wed, 30 Apr 2014 14:01:53 +0000
Message-ID: <2434.c41799572@nixpkgs.nixlore.dev>
In-Reply-To: <2434@nixpkgs.nixlore.dev>
References: <2434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2434#issuecomment-41799572
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by adding `CONFIG_FHANDLE` to kernel config.
