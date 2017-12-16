From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: allow user to disable tooltips
Date: Sat, 16 Dec 2017 20:37:50 +0000
Message-ID: <32741.c352209947@nixpkgs.nixlore.dev>
In-Reply-To: <32741@nixpkgs.nixlore.dev>
References: <32741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32741#issuecomment-352209947
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW I started to have another issue few days ago with Rambox, which is hard to debug - just the white screen after some usage

It is easy to reproduce by focusing and defocusing Rambox window, occasionally resizing it. The window becomes white when this is printed to the console:
```
[5268:1216/203518.057807:FATAL:partition_alloc.cc(934)] Check failed: page->num_allocated_slots != -1. 
```
