From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minitube: 2.4 -> 2.9
Date: Fri, 04 May 2018 14:35:49 +0000
Message-ID: <39977.c386621258@nixpkgs.nixlore.dev>
In-Reply-To: <39977@nixpkgs.nixlore.dev>
References: <39977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39977#issuecomment-386621258
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build and run this locally, it seems to work fine but I get these error messages:
```
$ result/bin/minitube 
[unknown] QIODevice::read (QFile, ":/functions.js"): device not open
[00007f68e0000c28] vdpau_avcodec generic error: Xlib is required for VDPAU
```
The second one is probably not related to this package, but the first one might be.
