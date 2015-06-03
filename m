From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot messages no longer shown during boot
Date: Wed, 03 Jun 2015 10:37:43 +0000
Message-ID: <8139.c108293966@nixpkgs.nixlore.dev>
In-Reply-To: <8139@nixpkgs.nixlore.dev>
References: <8139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-108293966
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also a difference in dmesg between good and broken boots:

```
--- bad 2015-06-03 13:31:46.414380706 +0300
+++ good    2015-06-03 13:31:56.962380305 +0300
@@ -121,12 +121,13 @@
 RCU: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=3
 NR_IRQS:2304 nr_irqs:448 0
 CPU 0 irqstacks, hard=f4808000 soft=f480a000
-Console: colour dummy device 80x25
+Console: colour VGA+ 80x25
 console [tty0] enabled
```
