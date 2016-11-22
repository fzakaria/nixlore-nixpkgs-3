From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to subscribe to security advisory notices for nixpkgs / nixos?
Date: Tue, 22 Nov 2016 12:57:46 +0000
Message-ID: <13515.c262233959@nixpkgs.nixlore.dev>
In-Reply-To: <13515@nixpkgs.nixlore.dev>
References: <13515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13515#issuecomment-262233959
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Security advisories from 2016-11-22 12:55 UTC

The following issues have been resolved in NixOS in unstable and
release-16.09. They remain potentially vulnerable on older major releases.

These patches will be released to the unstable and release-16.09 channels when
Hydra finishes building the "tested" job for each channel:

 - https://hydra.nixos.org/job/nixos/release-16.09/tested
 - https://hydra.nixos.org/job/nixos/trunk-combined/tested

master|release-16.09|Subject|Notes
---|---|---|---
d62069aca47e104632171fc27b5b5a828447131a|e5fe74f5ba0bf6474393d26f67ca82a925e98da1|linux: 4.4.33 -> 4.4.34|n/a
e4a1b76457d6c078cd60f8df84fea89a26dedd7b|4994f0ff21d0897e2fc557173faa9938f7d3545c|linux: 4.8.9 -> 4.8.10|n/a
bffae65060dad819df7c3a6e8901b6fbfdca5b47|c008fb09517e29cd8ddaeead678512ac0c72ab3f|rabbitmq-server: 3.5.6 -> 3.5.8 | [for unallocated CVEs](https://github.com/rabbitmq/rabbitmq-server/releases/tag/rabbitmq_v3_5_8)


If you'd like to participate in the next security vulnerability
roundup, as always, please leave a comment at #20462
