From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms: fix cve-2013-4276
Date: Sun, 25 Sep 2016 16:08:40 +0000
Message-ID: <18951.c249430073@nixpkgs.nixlore.dev>
In-Reply-To: <18951@nixpkgs.nixlore.dev>
References: <18951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18951#issuecomment-249430073
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only found it to be fixed by downstream distributions for this version: 

https://bugzilla.redhat.com/attachment.cgi?id=783274&action=diff
https://git.archlinux.org/svntogit/packages.git/tree/trunk/cve-2013-4276.patch?h=packages/lcms

It also seems they were not using version control back in time.
