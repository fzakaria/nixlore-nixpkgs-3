From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS lacks linux modules.builtin file
Date: Mon, 10 Oct 2016 12:48:37 +0000
Message-ID: <19426.c252609149@nixpkgs.nixlore.dev>
In-Reply-To: <19426@nixpkgs.nixlore.dev>
References: <19426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19426#issuecomment-252609149
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I do have this file:

```
$ ls -l /run/current-system/kernel-modules/lib/modules/4.4.24/modules.builtin
-r--r--r-- 7 root root 2243 Jan  1  1970 /run/current-system/kernel-modules/lib/modules/4.4.24/modules.builtin
```
