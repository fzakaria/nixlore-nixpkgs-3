From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 18.09: kubernetes: 1.10.5 -> 1.11.3
Date: Thu, 13 Sep 2018 17:03:23 +0000
Message-ID: <46598.c421079474@nixpkgs.nixlore.dev>
In-Reply-To: <46598@nixpkgs.nixlore.dev>
References: <46598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46598#issuecomment-421079474
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right on, I'm going on the assumption that 1.10 → 1.11 is right, as long as it's compatible (which you said it is). I'm assuming the 1.10 series may not receive updates, though I don't know what's the support cycle of kubernetes. Though [it looks like they support the three latest versions](https://stackoverflow.com/a/47037029/134494). So it's not critical, but a fine addition to update to 1.11.

Additionally [they say they are generally compatible with some skew in the versions](https://github.com/kubernetes/community/blob/master/contributors/design-proposals/release/versioning.md#supported-releases-and-component-skew).

And last, the first 1.11 release is from before the 18.09 branch-off, so it's double-plus-good to integrate it, as users would probably expect "latest stable version at the moment the OS version branched off".

:+1:
