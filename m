From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyflame build fails with hardened profile or kernel.yama.ptrace_scope = 1
Date: Thu, 18 Apr 2019 12:07:41 +0000
Message-ID: <52827.c484477625@nixpkgs.nixlore.dev>
In-Reply-To: <52827@nixpkgs.nixlore.dev>
References: <52827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52827#issuecomment-484477625
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#59814 doesn't fix this problem because the pyflame build's tests still fail on a NixOS with the hardened profile enabled:

```
E       AssertionError: assert not 'Failed to seize PID 5906: Operation not permitted\n'
```
