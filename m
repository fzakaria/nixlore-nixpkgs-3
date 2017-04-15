From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: add module
Date: Sat, 15 Apr 2017 12:58:54 +0000
Message-ID: <24928.c294291813@nixpkgs.nixlore.dev>
In-Reply-To: <24928@nixpkgs.nixlore.dev>
References: <24928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24928#issuecomment-294291813
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When looking at the man page there is no indication that calibration mode will improve effectiveness of this option: 

```
       -c, --calibrate
              Runs powertop in calibration mode.   When  running  on  battery,
              powertop can track power consumption as well as system activity.
              When there are enough measurements, powertop can start to report
              power  estimates.   One can get more accurate estimates by using
              this option to enable a  calibration  cycle.   This  will  cycle
              through  various  display  levels  and USB device activities and
              workloads.
```

So my guess is, that this is only required to get more accurate measurement results from powertop.

I can take a look at the source code though.
