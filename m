From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Closure size WIP
Date: Tue, 26 Jan 2016 00:21:21 +0000
Message-ID: <11597.c174742997@nixpkgs.nixlore.dev>
In-Reply-To: <11597@nixpkgs.nixlore.dev>
References: <11597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11597#issuecomment-174742997
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Jan 25, 2016 at 03:51:01PM -0800, Tuomas Tynkkynen wrote:

> Probably the subversion problem was caused by GCC 5 (which closure-size had but no longer seems to have) which had some changes in that area.

In my experiments it fixed by adding 

```
CPPFLAGS="-P";
```

But not sure if it correct solution.
