From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nauty: disable cpu feature detection
Date: Thu, 04 Apr 2019 13:11:36 +0000
Message-ID: <58961.c479890721@nixpkgs.nixlore.dev>
In-Reply-To: <58961@nixpkgs.nixlore.dev>
References: <58961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58961#issuecomment-479890721
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least [this page](https://gcc.gnu.org/onlinedocs/gcc/x86-Built-in-Functions.html) lists a `popcnt` feature but no `clz`. Could still be that gcc's `builtin_clz` is based on some other cpu feature, as https://stackoverflow.com/questions/9353973/implementation-of-builtin-clz seems to suggest.
