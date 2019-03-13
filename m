From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest-libre: fix build
Date: Wed, 13 Mar 2019 22:15:20 +0000
Message-ID: <57454.c472627307@nixpkgs.nixlore.dev>
In-Reply-To: <57454@nixpkgs.nixlore.dev>
References: <57454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57454#issuecomment-472627307
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it locally but cannot test it in a VM (crashes in Stage 1 due to #54509). 
Can be merged anyway because it's better than the current situation.
Also needs backporting to 19.03 where the build fails as well.
