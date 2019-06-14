From: "digitalsignalperson" <digitalsignalperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kernel config: use PREEMPT_VOLUNTARY
Date: Fri, 14 Jun 2019 02:21:25 +0000
Message-ID: <61162.c501943306@nixpkgs.nixlore.dev>
In-Reply-To: <61162@nixpkgs.nixlore.dev>
References: <61162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61162#issuecomment-501943306
X-GitHub-Login: digitalsignalperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in other words, on my x86_64 system on nixos-unstable, output from `zgrep PREEMPT /proc/config.gz` includes
```
CONFIG_PREEMPT_VOLUNTARY=y
# CONFIG_PREEMPT is not set
```
