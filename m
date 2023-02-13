From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Mon, 13 Feb 2023 19:26:58 +0000
Message-ID: <36392.c1428530402@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1428530402
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had issues with laptop + multiple external monitors for years. My workaround is that I now always switch to a text virtual console. I switch to `ctrl+alt+F2`, plug in my dock, give things a few seconds to settle, then switch back to my normal one. I do the same before I unplug.

I also _do not_ use any automatic layout program. I did use `kanshi` before, but I find it more likely to expose issues that I expect are race conditions in setting up and moving two external monitors at the same time.
