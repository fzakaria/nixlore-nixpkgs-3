From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 25 Nov 2015 21:05:05 +0000
Message-ID: <7701.c159731242@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159731242
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope to merge this year, finally. Preliminary plan:
- the jobset is likely to uncover many build problems, often relatively easy to fix (I assume), and
- having binaries on Hydra might attract more testers. As suggested by @manpages, some more visible announcement(s) would be done &ndash; I would suggest about the time when we have some binaries. 
- Then we could merge it to staging or master. (And best get some documentation by then.)
