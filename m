From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding mount options for swap
Date: Sun, 22 Dec 2019 22:59:15 +0000
Message-ID: <6603.c568310170@nixpkgs.nixlore.dev>
In-Reply-To: <6603@nixpkgs.nixlore.dev>
References: <6603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6603#issuecomment-568310170
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GCerar, according to the [man page](http://man7.org/linux/man-pages/man8/swapon.8.html) there is a single `discard=once` variant, which is NOT that bad idea:
> perform a single-time discard operation for the whole swap area at swapon
