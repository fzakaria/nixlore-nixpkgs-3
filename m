From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix unprivileged sandbox build
Date: Sun, 23 Dec 2018 17:07:49 +0000
Message-ID: <52672.c449650753@nixpkgs.nixlore.dev>
In-Reply-To: <52672@nixpkgs.nixlore.dev>
References: <52672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52672#issuecomment-449650753
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 23 Dec 2018 01:50:47 -0800, Jörg Thalheim <notifications@github.com> wrote:
> I updated the test list. Now it is only 5 out of 600 tests for coreutils that are disabled and are all related to `chgrp`, where the problem is that only one of the two groups in the sandbox are usable by the build user and 3 tests in gnulib, also related to ownership. If we would ever have a problem with those very basic commands, where are likely to catch this in other packages/nixos tests.
>
> Does this sound acceptable?

Yes, thank you!

> --
> You are receiving this because your review was requested.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/52672#issuecomment-449625510Non-text part: text/html
