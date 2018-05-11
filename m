From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Fri, 11 May 2018 07:14:58 +0000
Message-ID: <34409.c388281569@nixpkgs.nixlore.dev>
In-Reply-To: <34409@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#issuecomment-388281569
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The same error happens on current master.

I hadn't noticed that before pushing. I actually ran my tests against an outdated branch and only cherry-picked the commit. I was able to reproduce the issue on master and might be able to push a fix on the weekend.
