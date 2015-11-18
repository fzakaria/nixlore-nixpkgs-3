From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash test suite failure after staging merge
Date: Wed, 18 Nov 2015 11:48:53 +0000
Message-ID: <11084.c157688192@nixpkgs.nixlore.dev>
In-Reply-To: <11084@nixpkgs.nixlore.dev>
References: <11084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11084#issuecomment-157688192
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes:

> Don't use the same test name for multiple tests. GLib 2.46.0 doesn't allow this any more, and so the testsuite fails.
