From: "fryfrog" <fryfrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update export_kernel_fpu_functions.patch for 5.2?
Date: Fri, 20 Sep 2019 17:01:58 +0000
Message-ID: <64613.c533634074@nixpkgs.nixlore.dev>
In-Reply-To: <64613@nixpkgs.nixlore.dev>
References: <64613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64613#issuecomment-533634074
X-GitHub-Login: fryfrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to apply to 5.3 kernel :(

```
patching file arch/x86/include/asm/fpu/api.h
Hunk #1 succeeded at 19 (offset 1 line).
patching file arch/x86/kernel/fpu/core.c
Hunk #1 FAILED at 93.
Hunk #2 FAILED at 111.
Hunk #3 succeeded at 134 with fuzz 2 (offset 13 lines).
2 out of 3 hunks FAILED -- saving rejects to file arch/x86/kernel/fpu/core.c.rej
```
