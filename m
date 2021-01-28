From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: init at 5.0.2
Date: Thu, 28 Jan 2021 20:46:48 +0000
Message-ID: <35990.c769379224@nixpkgs.nixlore.dev>
In-Reply-To: <35990@nixpkgs.nixlore.dev>
References: <35990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35990#issuecomment-769379224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mt-caret Did you get it to work? I get
```
:: Processing package changes...
(  1/113) installing iana-etc                                   [###################################] 100%
(  2/113) installing filesystem                                 [###################################] 100%
(  3/113) installing linux-api-headers                          [###################################] 100%
(  4/113) installing tzdata                                     [###################################] 100%
*** buffer overflow detected ***: terminated

error: segmentation fault
```
when running `pacstrap`.
