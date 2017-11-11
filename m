From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: replaced by pgmanage-10.0.2
Date: Sat, 11 Nov 2017 08:37:29 +0000
Message-ID: <31241.c343649739@nixpkgs.nixlore.dev>
In-Reply-To: <31241@nixpkgs.nixlore.dev>
References: <31241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31241#issuecomment-343649739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's important that we switch to pgmanage in order to receive security updates.

It's better to be ready, but I find it unlikely that any security problems appear during the half-year.  I tried [a CVE search](https://cve.mitre.org/cgi-bin/cvekey.cgi?keyword=postage) and found nothing relevant to postage at all...
