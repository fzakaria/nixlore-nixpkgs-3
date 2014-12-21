From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop doesn't work out of the box
Date: Sun, 21 Dec 2014 22:53:39 +0000
Message-ID: <5424.c67788703@nixpkgs.nixlore.dev>
In-Reply-To: <5424@nixpkgs.nixlore.dev>
References: <5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5424#issuecomment-67788703
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, there are still issues with powertop:

```
$ LANG=C powertop
modprobe cpufreq_stats failedmodprobe msr failedLoaded 0 prior measurements
Cannot load from file /var/cache/powertop/saved_parameters.powertop
RAPL device for cpu 0
RAPL device for cpu 0
RAPL device for cpu 0
Devfreq not enabled
Cannot load from file /var/cache/powertop/saved_parameters.powertop
Leaving PowerTOP
*** Error in `powertop': corrupted double-linked list: 0x00000000080d0b20 ***
```

Any idea?
