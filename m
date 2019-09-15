From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please bump Expat to 2.2.8 with security fixes
Date: Sun, 15 Sep 2019 10:48:41 +0000
Message-ID: <68818.c531554960@nixpkgs.nixlore.dev>
In-Reply-To: <68818@nixpkgs.nixlore.dev>
References: <68818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68818#issuecomment-531554960
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian has a backport that might might for you:
https://sources.debian.org/src/expat/2.2.7-2/debian/patches/CVE-2019-15903_Deny_internal_entities_closing_the_doctype.patch/
