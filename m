From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop doesn't work out of the box
Date: Sun, 21 Dec 2014 23:33:00 +0000
Message-ID: <5424.c67789928@nixpkgs.nixlore.dev>
In-Reply-To: <5424@nixpkgs.nixlore.dev>
References: <5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5424#issuecomment-67789928
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, interesting. powertop works fine on my laptop, but I do get some errors at startup:

```
$ sudo powertop
modprobe cpufreq_stats failedmodprobe msr failedLoaded 750 prior measurements
RAPL device for cpu 0
Model-specific registers (MSR)           not found (try enabling CONFIG_X86_MSR).
[...]
```

On my desktop, however, I get the same error as you posted first (and powertop quits).
