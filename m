From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Thu, 01 May 2014 20:15:23 +0000
Message-ID: <2447.c41951595@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41951595
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't that make libc unusable outside nixos?

On Thu, May 1, 2014 at 10:04 PM, wmertens notifications@github.com wrote:

> Alternative to symlinking in /nix/var is to keep the data in /etc/zoneinfo
> and set the shell profile to export TZDIR if the data is not at
> /etc/zoneinfo.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41950547
> .

## 

www.debian.org - The Universal Operating System
