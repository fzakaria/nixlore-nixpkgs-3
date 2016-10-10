From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS lacks linux modules.builtin file
Date: Mon, 10 Oct 2016 15:30:01 +0000
Message-ID: <19426.c252656829@nixpkgs.nixlore.dev>
In-Reply-To: <19426@nixpkgs.nixlore.dev>
References: <19426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19426#issuecomment-252656829
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I, too, have the file:

``` bash
~> ls -la /run/current-system/kernel-modules/lib/modules/$(uname -r)/modules.builtin
-r--r--r-- 3 root root 2412 Dec 31  1969 /run/current-system/kernel-modules/lib/modules/4.8.1/modules.builtin
```
