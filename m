From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 02 May 2019 12:30:45 +0000
Message-ID: <60491.c488653882@nixpkgs.nixlore.dev>
In-Reply-To: <60491@nixpkgs.nixlore.dev>
References: <60491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60491#issuecomment-488653882
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 8.6.5 fails on staging-next.

I re-started https://hydra.nixos.org/build/92947674 and now it succeeds. It appears the problem is some transient phenomenon related to parallel building, i.e. a race condition in GHC's build system.
