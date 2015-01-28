From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsigsegv tests fail with recent kernels
Date: Wed, 28 Jan 2015 15:17:45 +0000
Message-ID: <6028.c71851247@nixpkgs.nixlore.dev>
In-Reply-To: <6028@nixpkgs.nixlore.dev>
References: <6028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6028#issuecomment-71851247
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand, Linus Torvalds seems to be trying to fix this bug in the kernel, acknowledging it as a regression in the userspace/kernel interface. So I think we should just wait for the kernel patches that fix this issue and apply them.

Relevant thread here: http://lists.opensuse.org/opensuse-factory/2015-01/msg00408.html
