From: "euantorano" <euantorano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Sat, 19 May 2018 09:09:11 +0000
Message-ID: <40556.c390391501@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-390391501
X-GitHub-Login: euantorano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien Yep, I've been trying that. Been hitting permission denied errors when running `nimble install` inside the script, probably because it's trying to write to somewhere like `$HOME/.nimble`. I also can't find `libgc` which is required for the boehm GC tests.
