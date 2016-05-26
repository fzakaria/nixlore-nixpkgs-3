From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotier-one: crashing on master
Date: Thu, 26 May 2016 19:36:18 +0000
Message-ID: <15438.c221971985@nixpkgs.nixlore.dev>
In-Reply-To: <15438@nixpkgs.nixlore.dev>
References: <15438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15438#issuecomment-221971985
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried different levels and it still crashes, starting to think it's one of the other options enabled here: https://github.com/zerotier/ZeroTierOne/blob/9cc2733ed877faed30154035f0efe95633e88ac2/make-linux.mk#L71-L77 since the `ZT_DEBUG` block works fine.
