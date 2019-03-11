From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.0.1 -> 1.1.0
Date: Mon, 11 Mar 2019 22:57:01 +0000
Message-ID: <57364.c471773310@nixpkgs.nixlore.dev>
In-Reply-To: <57364@nixpkgs.nixlore.dev>
References: <57364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57364#issuecomment-471773310
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-build ~/nixpkgs -A syncthing` on my local checkout of this PR branch as usual without prefetching, and got the same hash mismatches as @bachp.  x86_64-linux here.

I recall seeing similar issues in the past which turned out to be caused by differences of macOS vs linux file systems (case-sensitive vs. non-case-sensitive).  Could this be the cause here? If you have access to both a mac and a linux box you can have a look...
