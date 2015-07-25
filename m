From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ARM SD card image expressions
Date: Sat, 25 Jul 2015 10:38:20 +0000
Message-ID: <8978.c124833125@nixpkgs.nixlore.dev>
In-Reply-To: <8978@nixpkgs.nixlore.dev>
References: <8978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8978#issuecomment-124833125
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great stuff!

Question. I know that Buildroot uses genext2fs to generate ext2 filesystems (which are easily transformed into ext3/4). Looking at the code you wrote using debugfs from e2fsprogs, it looks like a (relatively) cumbersome tool. Did you consider using genext2fs?
