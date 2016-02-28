From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Sun, 28 Feb 2016 22:57:16 +0000
Message-ID: <13447.c189963243@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-189963243
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll merge this in a few days unless there are any issues with the PR.

@domenkozar do you think this is worthy of merging into new 16.03 branch? tl;dr: this should fix (at least make usable when they are not degraded) RAID arrays with non-native metadata, for example Intel fake RAID arrays (I don't know of any others).
