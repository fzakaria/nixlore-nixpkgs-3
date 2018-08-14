From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass "exclude" args to mksquashfs for storage-deficient devices
Date: Tue, 14 Aug 2018 11:22:46 +0000
Message-ID: <42795.c412839479@nixpkgs.nixlore.dev>
In-Reply-To: <42795@nixpkgs.nixlore.dev>
References: <42795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42795#issuecomment-412839479
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  "exclude lib*.a and man pages" without having to hack every derivation that currently installs them.

All of these cases should be fixed by using multiple outputs. I would imagine most of the packages in the default install already do that, do you have any specific list of packages which need this treatment?
