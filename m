From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Compile glibc without -fstack-protector.
Date: Fri, 22 Jun 2012 04:01:53 +0000
Message-ID: <1.c6500143@nixpkgs.nixlore.dev>
In-Reply-To: <1@nixpkgs.nixlore.dev>
References: <1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1#issuecomment-6500143
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://wiki.ubuntu.com/GccSsp - but that was dated 2006, and for example the kernel now fully supports it.
is anyone working on fully supporting ssp-builds? if not, i'd pick it up.
