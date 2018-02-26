From: "fragamus" <fragamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 3.1.1 -> 4.0.3
Date: Mon, 26 Feb 2018 21:11:54 +0000
Message-ID: <34893.c368651980@nixpkgs.nixlore.dev>
In-Reply-To: <34893@nixpkgs.nixlore.dev>
References: <34893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34893#issuecomment-368651980
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running 17.09 stable, I did this:

git clone git@github.com:NixOS/nixpkgs.git
cd nixpkgs
nix-build -A swift

And I got this:

/tmp/nix-build-swift-4.0.3.drv-0/src/lldb/include/lldb/Utility/TaskPool.h:122:12: error: no member named 'bind' in namespace 'std'

Should I start a new issue on this?
