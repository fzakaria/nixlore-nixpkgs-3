From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 23:33:49 +0000
Message-ID: <23026.c294047877@nixpkgs.nixlore.dev>
In-Reply-To: <23026@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#issuecomment-294047877
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been (intermittently) following this PR with much anticipation.

> Just to reiterate, I literally cannot build disk images on several platforms. Either they take half an hour on EC2, or simply do not work under at least two local virtualization solutions.

This is huge to me. I think the costs in terms of discrepancies can be minimized, and what's left is made up for in speed and portability.

In concept, I'm a big :+1: on this. It looks like we have a path forward without using `fakechroot`, and I'm sure we'll come up with a solution to the problem of bootloader installation.

(Where "we" mostly means @copumpkin, I suspect -- I'll mostly be cheering from the sidelines on this one)
