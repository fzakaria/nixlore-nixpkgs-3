From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc can't find limits.h
Date: Fri, 20 Sep 2019 23:54:50 +0000
Message-ID: <69172.c533747001@nixpkgs.nixlore.dev>
In-Reply-To: <69172@nixpkgs.nixlore.dev>
References: <69172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69172#issuecomment-533747001
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that gcc7 will work. I think we just need this set:

https://github.com/NixOS/nixpkgs/pull/48286/commits/412093994b9a4fe0fa7da99d1947effc85d9070b#diff-b1a3f1225fcb3cbbdfdfa5759b979f7dR198
