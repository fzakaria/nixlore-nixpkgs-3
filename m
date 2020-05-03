From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unar: 1.10.1 -> 1.10.7
Date: Sun, 03 May 2020 10:19:32 +0000
Message-ID: <86628.c623087106@nixpkgs.nixlore.dev>
In-Reply-To: <86628@nixpkgs.nixlore.dev>
References: <86628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86628#issuecomment-623087106
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently testing this PR (as a replacement for the old `p7zip`) and I couldn't manage to build it:

```
gcc: error: unar.m: Objective-C compiler not installed on this system
gcc: error: CommandLineCommon.m: Objective-C compiler not installed on this system
```

Any suggestions ?
