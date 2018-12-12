From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable segfaults on image upload
Date: Wed, 12 Dec 2018 10:19:20 +0000
Message-ID: <51870.c446535858@nixpkgs.nixlore.dev>
In-Reply-To: <51870@nixpkgs.nixlore.dev>
References: <51870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51870#issuecomment-446535858
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a null pointer dereference.

> [39113.163736] chrome[11002]: segfault at 0 ip 00007ff0ea0ba9fd sp 00007ffd748a81c8 error 6 in libc-2.27.so[7ff0e9f69000+1aa000]
> [40848.153486] opera[18375]: segfault at 0 ip 00007effeb66f9fd sp 00007fff82ed37b8 error 6 in libc-2.27.so[7effeb51e000+1aa000]
>
