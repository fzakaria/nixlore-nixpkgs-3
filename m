From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS lacks linux modules.builtin file
Date: Mon, 10 Oct 2016 16:50:53 +0000
Message-ID: <19426.c252677082@nixpkgs.nixlore.dev>
In-Reply-To: <19426@nixpkgs.nixlore.dev>
References: <19426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19426#issuecomment-252677082
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I, too, don't have this file on 16.03 and 16.09:

```
$ ls -l /run/current-system/kernel-modules/lib/modules/$(uname -r)/modules.builtin*
-r--r--r-- 1 root root 0 Jan  1  1970 /run/current-system/kernel-modules/lib/modules/4.4.19/modules.builtin.bin
```
