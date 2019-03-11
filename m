From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proot: update, consolidate, python extension support
Date: Mon, 11 Mar 2019 03:19:59 +0000
Message-ID: <57195.c471391384@nixpkgs.nixlore.dev>
In-Reply-To: <57195@nixpkgs.nixlore.dev>
References: <57195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57195#issuecomment-471391384
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested on RHEL7 and there are multiple regressions: -0 and -k options don't work. This is not a happening on NixOS though, so I guess this is okay to merge.
