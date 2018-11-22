From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] elfutils: 0.174 -> 0.175, clean a bit, fix and enable tests and hardening
Date: Thu, 22 Nov 2018 11:33:26 +0000
Message-ID: <50456.c441002483@nixpkgs.nixlore.dev>
In-Reply-To: <50456@nixpkgs.nixlore.dev>
References: <50456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50456#issuecomment-441002483
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this PR after I merged #50797 so the version bump is done in staging already.

Regarding build checks: there is still one failing on aarch64 -> `FAIL: run-backtrace-native.sh`

The rest LGTM (removing bzip2, keeping format hardening, support for PaX flags)
