From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 5.1: enable crashDump
Date: Tue, 28 Apr 2020 12:31:52 +0000
Message-ID: <61351.c620575866@nixpkgs.nixlore.dev>
In-Reply-To: <61351@nixpkgs.nixlore.dev>
References: <61351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61351#issuecomment-620575866
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No space left on device can not only happen on no space left, it can also happen if there are no inodes left. Please check that you have inodes left with `df -i`. I'll close this given that it is close to a year old now, if you still have this problem, comment and I'll reopen.
