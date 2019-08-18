From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Sun, 18 Aug 2019 11:31:18 +0000
Message-ID: <55973.c522313605@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#issuecomment-522313605
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the `relocation error` messages from above [are claimed](https://sourceware.org/ml/libc-alpha/2019-08/msg00029.html) to be gone since glibc 2.30, which has [a WIP PR](https://github.com/NixOS/nixpkgs/pull/66528).
