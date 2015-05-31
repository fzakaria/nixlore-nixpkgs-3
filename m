From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: update to 227
Date: Sun, 31 May 2015 05:26:25 +0000
Message-ID: <6671.c107128863@nixpkgs.nixlore.dev>
In-Reply-To: <6671@nixpkgs.nixlore.dev>
References: <6671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6671#issuecomment-107128863
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this (on an ARM board) and udev on stage-1 crashes. It still boots successfully, though.

```
starting version 220
Assertion 'manager->pid == getpid()' failed at src/udev/udevd.c:568, function event_queue_insert(). Aborting.
starting device mapper and LVM...
```
