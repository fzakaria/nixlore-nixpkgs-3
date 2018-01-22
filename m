From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.31 -> 0.32
Date: Mon, 22 Jan 2018 00:48:11 +0000
Message-ID: <34106.c359297486@nixpkgs.nixlore.dev>
In-Reply-To: <34106@nixpkgs.nixlore.dev>
References: <34106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34106#issuecomment-359297486
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it is.
According to https://www.phoronix.com/scan.php?page=news_item&px=Linux-4.9-4.14-Retpoline, the fixes should be available for the kernels available in Nixpkgs (>= 4.14.14 or >= 4.9.77)
But they need to be built with gcc >= 7.3, which is not yet available, according to https://www.phoronix.com/scan.php?page=news_item&px=GCC-7-Gets-Retpolines.
