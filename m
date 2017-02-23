From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686 swap problems in tests (master)
Date: Thu, 23 Feb 2017 17:20:12 +0000
Message-ID: <23107.c282059070@nixpkgs.nixlore.dev>
In-Reply-To: <23107@nixpkgs.nixlore.dev>
References: <23107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23107#issuecomment-282059070
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this on this test:
```
machine# KVM internal error. Suberror: 1
machine# emulation failure
machine# EAX=d70d9dc8 EBX=00018000 ECX=0000007b EDX=00000000
machine# ESI=ceb74000 EDI=d584ee00 EBP=d70d9e24 ESP=d70d9dc4
machine# EIP=d584ee00 EFL=00010083 [--S---C] CPL=0 II=0 A20=1 SMM=0 HLT=0
machine# ES =007b 00000000 ffffffff 00c0f300 DPL=3 DS   [-WA]
machine# CS =0060 00000000 ffffffff 00c09b00 DPL=0 CS32 [-RA]
machine# SS =0068 00000000 ffffffff 00c09300 DPL=0 DS   [-WA]
machine# DS =007b 00000000 ffffffff 00c0f300 DPL=3 DS   [-WA]
machine# FS =00d8 0169f000 ffffffff 00809300 DPL=0 DS16 [-WA]
machine# GS =00e0 d7647200 00000018 00409100 DPL=0 DS   [--A]
machine# LDT=0000 00000000 ffffffff 00000000
machine# TR =0080 d7645080 0000206b 00008b00 DPL=0 TSS32-busy
machine# GDT=     d763c000 000000ff
machine# IDT=     fffba000 000007ff
machine# CR0=80050033 CR2=d603b478 CR3=0bfb3000 CR4=000006b0
machine# DR0=00000000 DR1=00000000 DR2=00000000 DR3=00000000 
machine# DR6=ffff0ff0 DR7=00000400
machine# EFER=0000000000000000
machine# Code=00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 <00> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
```
