From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuptime: 5.2.6 -> 5.2.7
Date: Thu, 31 Dec 2026 00:16:52 +0000
Message-ID: <601470.c8239078714@nixpkgs.nixlore.dev>
In-Reply-To: <601470@nixpkgs.nixlore.dev>
References: <601470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601470#issuecomment-8239078714
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[14.00s] machine: (finished: waiting for unit multi-user.target, in 12.83 seconds)
[14.00s] machine: must succeed: tuptime | grep 'System startups:[[:blank:]]*1'
[14.07s] machine: (finished: must succeed: tuptime | grep 'System startups:[[:blank:]]*1', in 0.08 seconds)
[14.07s] machine: must succeed: tuptime | grep 'System uptime:[[:blank:]]*100.0%'
[14.14s] machine: output: 
[14.14s] !!! Traceback (most recent call last):
[14.14s] !!!   File "<string>", line 5, in <module>
[14.14s] !!!     machine.succeed("tuptime | grep 'System uptime:[[:blank:]]*100.0%'")
[14.14s] !!! 
[14.14s] !!! RequestedAssertionFailed: command `tuptime | grep 'System uptime:[[:blank:]]*100.0%'` failed (exit code 1)
[14.14s] cleanup
[14.14s] kill QemuMachine (pid 46)
```
