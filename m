From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libvpx: fix loongarch64-linux build
Date: Tue, 15 Dec 2026 11:03:45 +0000
Message-ID: <601759.c7732677802@nixpkgs.nixlore.dev>
In-Reply-To: <601759@nixpkgs.nixlore.dev>
References: <601759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601759#issuecomment-7732677802
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, weird. It's doing some wonky things anyway so I'll make a followup

```
configureFlags: ... --enable-static\ --disable-shared ...
...
./configure: line 450: __disable_shared: command not found
```
