From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 60: lua-5.3.5: 1 advisory
Date: Wed, 13 Nov 2019 14:37:01 +0000
Message-ID: <54799.c553431041@nixpkgs.nixlore.dev>
In-Reply-To: <54799@nixpkgs.nixlore.dev>
References: <54799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54799#issuecomment-553431041
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no new release from upstream. Looks like the discussion sort of fizzled out:
http://lua.2524044.n2.nabble.com/Bug-Report-Use-after-free-in-debug-upvaluejoin-tc7685506.html

Ubuntu and RHEL apply a patch for this, see for example:
http://launchpadlibrarian.net/417853567/lua5.3_5.3.3-1_5.3.3-1ubuntu0.18.10.1.diff.gz
