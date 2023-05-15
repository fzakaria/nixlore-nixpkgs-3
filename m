From: "joho1001" <joho1001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Mon, 15 May 2023 07:37:21 +0000
Message-ID: <36392.c1547339414@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1547339414
X-GitHub-Login: joho1001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KenMacD: Your workaround stops the flickering  
It also works to unplug, wait for setteling and plug again.

> I've had issues with laptop + multiple external monitors for years. My workaround is that I now always switch to a text virtual console. I switch to `ctrl+alt+F2`, plug in my dock, give things a few seconds to settle, then switch back to my normal one. I do the same before I unplug.

Same issue with 
- Debian bookworm 
- on HP ZBOOK Firefly 14
- no difference with nvidia or nouveau
