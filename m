From: "Aver1y" <Aver1y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken AlpineLinux repo links
Date: Fri, 15 May 2020 15:22:33 +0000
Message-ID: <87892.c629303558@nixpkgs.nixlore.dev>
In-Reply-To: <87892@nixpkgs.nixlore.dev>
References: <87892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87892#issuecomment-629303558
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason only some (a minority actually) of those links are broken. However the version without the `cgit` part always seems to work. Should we just change them all or only the broken ones. Maybe the ones which aren't broken yet will become so in the future.

E.g.: https://git.alpinelinux.org/cgit/aports/plain/community/xterm/posix-ptys.patch?id=3aa532e77875fa1db18c7fcb938b16647031bcc1
