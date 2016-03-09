From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chrome segfault
Date: Wed, 09 Mar 2016 06:41:31 +0000
Message-ID: <13782.c194140755@nixpkgs.nixlore.dev>
In-Reply-To: <13782@nixpkgs.nixlore.dev>
References: <13782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13782#issuecomment-194140755
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant issue: https://bugs.chromium.org/p/chromium/issues/detail?id=318646

It looks like you might not have sse2 support? Can you give the output of /proc/cpuinfo?
