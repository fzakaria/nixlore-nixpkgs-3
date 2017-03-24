From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iana-etc: 2.30 -> 20170317
Date: Fri, 24 Mar 2017 16:25:12 +0000
Message-ID: <24053.c289071553@nixpkgs.nixlore.dev>
In-Reply-To: <24053@nixpkgs.nixlore.dev>
References: <24053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24053#issuecomment-289071553
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW locally I just grabbed the files from debian's "netbase": https://packages.debian.org/sid/netbase (git source repo: https://anonscm.debian.org/cgit/users/md/netbase.git/tree/) which might be a reasonable source for the data.

**EDIT**: Another alternative, which is apparently used as one of the sources for the debian version, would be to use these files from FreeBSD: [/etc/protocols](https://svnweb.freebsd.org/base/head/etc/protocols) and [/etc/services](https://svnweb.freebsd.org/base/head/etc/services).  They seem more up-to-date and complete than what's included in Debian (not sure why).
