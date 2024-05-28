From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corruption of files used during init(rd) prevents boot
Date: Tue, 28 May 2024 22:41:13 +0000
Message-ID: <61755.c2136225062@nixpkgs.nixlore.dev>
In-Reply-To: <61755@nixpkgs.nixlore.dev>
References: <61755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61755#issuecomment-2136225062
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to reawaken this: Today I ran into this issue, on a family member's machine. It's nixpkgs unstable from a couple weeks ago. So #98544 did not fix this. That machine is on btrfs, don't know whether that's relevant.

Until somebody has tuits for investigating this further, I suggest we just continue recording cases here.
