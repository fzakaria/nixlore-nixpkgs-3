From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afl: Fix afl-qemu build by applying new patches
Date: Fri, 13 Mar 2020 08:07:01 +0000
Message-ID: <82432.r374108893@nixpkgs.nixlore.dev>
In-Reply-To: <82432@nixpkgs.nixlore.dev>
References: <82432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82432#pullrequestreview-374108893
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could we apply both syscall patches and have the glibc compilation fix patch only modify what needs to be changed for compilation to succeed? I don't think the part after `@@ -11688,8 +11697,20 @@ abi_long do_syscall(void *cpu_env, int n` is different.
