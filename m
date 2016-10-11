From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powerline-config tmux setup fails in 16.09 due to out-of-date powerline vs. new tmux
Date: Tue, 11 Oct 2016 22:32:20 +0000
Message-ID: <19466.c253066892@nixpkgs.nixlore.dev>
In-Reply-To: <19466@nixpkgs.nixlore.dev>
References: <19466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19466#issuecomment-253066892
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simple fix ([updating powerline](https://github.com/therealpxc/nixpkgs/commit/6f41624689c1511fe09884ce44a017a1e04593f4)) seems to work, but I haven't examined the fix to see if it causes other problems or misses some files in the new release or anything like that.
