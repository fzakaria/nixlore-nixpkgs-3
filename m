From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clawsMail: 3.13.0 -> 3.13.1 (CVE-2015-8614)
Date: Wed, 23 Dec 2015 18:24:50 +0000
Message-ID: <11910.c166963467@nixpkgs.nixlore.dev>
In-Reply-To: <11910@nixpkgs.nixlore.dev>
References: <11910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11910#issuecomment-166963467
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat After looking at http://git.claws-mail.org/?p=claws.git;a=blob;f=NEWS;h=f717c2abe3fa6f7ec6dbdf9ec5ffcf95b8dabb42;hb=HEAD I think we should cherry-pick this (and the rest of the fixes to this expression) into 15.09. In 3.12.0 there was already a fix for CVE-2010-5109 and the commit history for the affected file `src/codeconv.c` shows that 3.11.1 is indeed also vulnerable to CVE-2015-8614.
