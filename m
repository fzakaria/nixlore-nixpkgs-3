From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: rename cleanup interval, clean up hourly by default
Date: Thu, 31 Dec 2026 18:35:37 +0000
Message-ID: <609799.c8262409800@nixpkgs.nixlore.dev>
In-Reply-To: <609799@nixpkgs.nixlore.dev>
References: <609799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609799#issuecomment-8262409800
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231183537.YkZkPBBsjV6F4cpCb3U7-3V_97lfwLua9BMMH4ejE9U@z>

I agree we should align with upstream but not with the rename or the description expansion. It's obvious that when machine is sleeping it won't do work.

I suggest we do the 1h change and also add a release note for 27.05 to advertise it.
