From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skarnet software: Rename attributes & split outputs
Date: Tue, 24 Jul 2018 07:02:22 +0000
Message-ID: <43980.c407302985@nixpkgs.nixlore.dev>
In-Reply-To: <43980@nixpkgs.nixlore.dev>
References: <43980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43980#issuecomment-407302985
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh,

```
clang-5.0: error: unable to execute command: posix_spawn failed: Resource temporarily unavailable
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:136: background] Error 1
```

Since the other build on darwin was successful, I’ll assume this was just a temporary hickup of the build machine.
