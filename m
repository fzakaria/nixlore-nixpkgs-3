From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: be more specific in the nscd.enable description on what breaks
Date: Sat, 25 Apr 2020 16:17:02 +0000
Message-ID: <86010.c619403579@nixpkgs.nixlore.dev>
In-Reply-To: <86010@nixpkgs.nixlore.dev>
References: <86010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86010#issuecomment-619403579
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe also mention that turning this off/on requires a reboot as processes may have the old state in their caches?
