From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost fiber: compile error stray '\357' in program
Date: Sat, 29 Sep 2018 20:13:05 +0000
Message-ID: <47537.c425672599@nixpkgs.nixlore.dev>
In-Reply-To: <47537@nixpkgs.nixlore.dev>
References: <47537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47537#issuecomment-425672599
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what vim shows:
```
#line 1 "include/boost/fiber/detail/context_spmc_queue.hpp"
<feff>﻿
//          Copyright Oliver Kowalke 2013.
// Distributed under the Boost Software License, Version 1.0.
//    (See accompanying file LICENSE_1_0.txt or copy at
//          http://www.boost.org/LICENSE_1_0.txt)
...
```
The `<feff>` seems wrong.
