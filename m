From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] os-prober: add missing dmraid, lvm2 dependencies
Date: Fri, 03 Jan 2020 12:54:07 +0000
Message-ID: <76843.c570564454@nixpkgs.nixlore.dev>
In-Reply-To: <76843@nixpkgs.nixlore.dev>
References: <76843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76843#issuecomment-570564454
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added dmraid. lsblk is already added by libuuid. The only commands that aren't in the program's PATH currently are log-output and anna-install.

**Edit:** ~~Should I maybe add util-linux as well? Because it appears that lsblk, while being exported by libuuid, "belongs to" util-linux (with libuuid being a subproject of util-linux).~~
