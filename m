From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 10
Date: Wed, 23 Nov 2016 13:58:11 +0000
Message-ID: <20647.c262519040@nixpkgs.nixlore.dev>
In-Reply-To: <20647@nixpkgs.nixlore.dev>
References: <20647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20647#issuecomment-262519040
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP and wireshark were updated recently to fix the mentioned issues.

Patch for [#706735](https://lwn.net/Vulnerabilities/706735/) is in Linux kernel 4.8.10 (which we already have) but looks like the other issue isn't patched already.
