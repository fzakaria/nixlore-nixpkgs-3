From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 50 (master)
Date: Wed, 31 Oct 2018 09:26:40 +0000
Message-ID: <49463.c434617623@nixpkgs.nixlore.dev>
In-Reply-To: <49463@nixpkgs.nixlore.dev>
References: <49463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49463#issuecomment-434617623
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today there was  new libcurl release which addresses a few minor security issues:

 - CVE-2018-16839: SASL password overflow via integer overflow
 - CVE-2018-16840: use-after-free in handle close
 - CVE-2018-16842: warning message out-of-buffer read 

https://curl.haxx.se/changes.html#7_62_0

Should probably also tracked above and in the release branches.
