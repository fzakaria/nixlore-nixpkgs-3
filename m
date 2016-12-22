From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Unstable and 16.09 Release Channel Not Updating
Date: Thu, 22 Dec 2016 09:45:07 +0000
Message-ID: <21145.c268760463@nixpkgs.nixlore.dev>
In-Reply-To: <21145@nixpkgs.nixlore.dev>
References: <21145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21145#issuecomment-268760463
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general there aren't, but the last one fully-built on Hydra is relatively old, meaning there were a lot of changes on master since then, so the merge would create lots of new jobs by itself. My tool estimates ~10k just for x86_64-linux and it doesn't count e.g. Haskell stuff. There are thousands of jobs queued for master even now :-/

It isn't that bad, really; I remember periods where the lag was counted in months :-)
