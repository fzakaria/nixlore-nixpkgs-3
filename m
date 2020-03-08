From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.15.2 -> 1.15.3
Date: Sun, 08 Mar 2020 16:12:22 +0000
Message-ID: <82060.c596222137@nixpkgs.nixlore.dev>
In-Reply-To: <82060@nixpkgs.nixlore.dev>
References: <82060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82060#issuecomment-596222137
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The news, so should mostly be bug fixes:
> libinput 1.15.3 is now available. The main change here is an end to the
regressions we've seen since 1.15.1 caused by the code to adjust the slot
count. This code had side-effects on multiple devices (including identifying
an issue in libevdev) but since it's only needed on serial ALPS devices, it
is now restricted to ALPS devices only.
> 
> Two coverity fixes, some minor fixes with libinput record/replay and a fix
for the test suite. Everything else is CI-related.
