From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opa: update
Date: Wed, 26 Oct 2016 17:42:47 +0000
Message-ID: <19806.c256423785@nixpkgs.nixlore.dev>
In-Reply-To: <19806@nixpkgs.nixlore.dev>
References: <19806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19806#issuecomment-256423785
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
▶ cat /proc/cpuinfo | grep 'model name' -B 4 | grep -v processor | sort | uniq
--
cpu family      : 6
model           : 78
model name      : Intel(R) Core(TM) m3-6Y30 CPU @ 0.90GHz
vendor_id       : GenuineIntel

▶ uname -a
Linux nixus 4.8.4 #1-NixOS SMP Sat Oct 22 10:41:00 UTC 2016 x86_64 GNU/Linux                                                                                                                                                                                   
▶ nixos-version
17.03pre94330.d333ec5 (Gorilla)
```
