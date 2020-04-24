From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 24 Apr 2020 12:45:51 +0000
Message-ID: <84117.c618986873@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-618986873
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For simplicity's sake, could we rename the package to just yuzu? I feel like yuzu-mainline is needlessly verbose.

Sounds good, done.

> Does setting NIX_CFLAGS_COMPILE = "-Wno-error=conversion"; help?

Looks like it does, though a fix is already PR'd as well: yuzu-emu/yuzu/pull/3786
I'll include it and update the package for now, we can remove it when updating the package later.

Edit: Oh, it looks like that got merged just a few second ago. 
Edit 2: Turns out their bot takes a while to merge it into the mainline repo? Should be ready tonight.
