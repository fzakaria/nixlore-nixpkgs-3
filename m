From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kernel config: use PREEMPT_VOLUNTARY
Date: Tue, 14 May 2019 08:59:45 +0000
Message-ID: <61162.c492151514@nixpkgs.nixlore.dev>
In-Reply-To: <61162@nixpkgs.nixlore.dev>
References: <61162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61162#issuecomment-492151514
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, perhaps I'm missing something but on master I get
```
% grep PREEMPT $(nix-build -A linux_latest.configfile)
# CONFIG_PREEMPT_NONE is not set
CONFIG_PREEMPT_VOLUNTARY=y
# CONFIG_PREEMPT is not set
```
