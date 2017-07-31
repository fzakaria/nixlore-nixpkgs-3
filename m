From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default gcc to 7.x
Date: Mon, 31 Jul 2017 20:32:37 +0000
Message-ID: <27794.c319187761@nixpkgs.nixlore.dev>
In-Reply-To: <27794@nixpkgs.nixlore.dev>
References: <27794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27794#issuecomment-319187761
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to help with the GCC 6 and/or GCC 7 effort. Currently testing a rebuild of my desktop and laptop configurations with a local merge of the gcc-6 branch and master.

I tried the GCC 7 branch yesterday and managed to patch a few projects to get them to compile, however, the ruby executable compiled by gcc 7.1 seemed to segfault when used to build another package. (can get more details if wanted)
