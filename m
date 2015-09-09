From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower needs modprobe
Date: Wed, 09 Sep 2015 11:37:16 +0000
Message-ID: <9611.c138883985@nixpkgs.nixlore.dev>
In-Reply-To: <9611@nixpkgs.nixlore.dev>
References: <9611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9611#issuecomment-138883985
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then I don't know if there is a good common default.

```
$ cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors 
ondemand performance
```
