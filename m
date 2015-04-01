From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv pulling in impure paths
Date: Wed, 01 Apr 2015 18:11:11 +0000
Message-ID: <6925.c88580592@nixpkgs.nixlore.dev>
In-Reply-To: <6925@nixpkgs.nixlore.dev>
References: <6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6925#issuecomment-88580592
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm almost certain this is cmake's fault. I've also had cmake-built derivations pull in impure deps on non-nixos systems. I'm currently working on a patch for this, so I'll see if this issue also gets fixed with the patch.
