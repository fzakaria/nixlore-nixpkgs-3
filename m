From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Tue, 14 Jan 2020 09:18:49 +0000
Message-ID: <66528.c574079291@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-574079291
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were some conflicts in merge with latest `staging`, so I did rebase to skip conflict resolution in merge commit. Only thing I modified is `glibc: remove outdated patches` commit with removal of some new patches which are not needed in 2.30.
New evaluation is started :)
I will continue working on `syslinux`, which is another blocker.
