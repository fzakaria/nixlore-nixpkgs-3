From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: Use /bin/hostname on darwin. Fixes #11012.
Date: Mon, 14 Dec 2015 14:43:12 +0000
Message-ID: <11691.c164454481@nixpkgs.nixlore.dev>
In-Reply-To: <11691@nixpkgs.nixlore.dev>
References: <11691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11691#issuecomment-164454481
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It comes from the [`shell_cmds`](http://www.opensource.apple.com/source/shell_cmds/shell_cmds-118/hostname/hostname.c) project, which I don't think has been packaged yet. Probably wouldn't be much work to do that, but this should be fine for now.

cc @pikajude
