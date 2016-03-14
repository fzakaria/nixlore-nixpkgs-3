From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add: XAPI (or Xenserver or XCP) + dependencies
Date: Mon, 14 Mar 2016 22:39:43 +0000
Message-ID: <5529.c196551713@nixpkgs.nixlore.dev>
In-Reply-To: <5529@nixpkgs.nixlore.dev>
References: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529#issuecomment-196551713
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still being worked on? I'd be happy to merge it, looks cool. Seems like travis failed with a legitimate error, though:

```
=== Verifying that nixpkgs evaluates...

error: anonymous function at /home/travis/build/NixOS/nixpkgs/pkgs/applications/virtualization/xapi/forkexecd/default.nix:1:1 called without required argument ‘xenserver-buildroot’, at /home/travis/build/NixOS/nixpkgs/lib/customisation.nix:58:12
```
