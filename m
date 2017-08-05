From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Sat, 05 Aug 2017 02:36:54 +0000
Message-ID: <27935.c320389943@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#issuecomment-320389943
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Final remark.I had the following grsec complaint last week:
<pre>
"cannot execute /run/current-system/sw/bin/bridge-stp usermode helper"
</pre>
So, the above kmod patch is an updated version. I am still unsure about the bin and sbin stuff. Maybe bridge-stp should be moved to sbin/ and we remove bin/ from the list.

Anyway, good luck with the PR's. I hope it gets through without a fuss.

Best.
