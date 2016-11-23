From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 10
Date: Wed, 23 Nov 2016 13:58:42 +0000
Message-ID: <20647.c262519149@nixpkgs.nixlore.dev>
In-Reply-To: <20647@nixpkgs.nixlore.dev>
References: <20647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20647#issuecomment-262519149
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh hrm I already marked the kernel as done. Unchecked 706735. (I marked it done b/c we had all the up to date kernels, is how I usually approach those.)

Qemu looks like we need an additional patch for `CVE-2016-7907`.
