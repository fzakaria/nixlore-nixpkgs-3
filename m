From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Tue, 23 Feb 2016 03:18:19 +0000
Message-ID: <13119.c187504101@nixpkgs.nixlore.dev>
In-Reply-To: <13119@nixpkgs.nixlore.dev>
References: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-187504101
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I need to add `-r` option to the read command to allow backslashes to be interpreted literally. While it will work in Bash, I'm not sure about ASH. If Busybox's ash is a derivative of dash, then the `-r` option for `read` should be supported no? No manuals say it there's an option like that. Will need to test it tomorrow.
