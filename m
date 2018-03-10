From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird memory leak.
Date: Sat, 10 Mar 2018 14:21:57 +0000
Message-ID: <35963.c372033562@nixpkgs.nixlore.dev>
In-Reply-To: <35963@nixpkgs.nixlore.dev>
References: <35963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35963#issuecomment-372033562
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on unstable, and currently whenever I log out the memory usage goes down when I log back in. (example: 12GiB RAM, 10GiB swap logout, still high, but around 6GiB RAM when log back in)

So, it appears to be a userspace issue for the most part now.
