From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: criu package requires CONFIG_CHECKPOINT_RESTORE kernel option to work
Date: Thu, 22 Jan 2015 19:12:31 +0000
Message-ID: <3982.c71079381@nixpkgs.nixlore.dev>
In-Reply-To: <3982@nixpkgs.nixlore.dev>
References: <3982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3982#issuecomment-71079381
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we mark it broken for nixos only? Or perhaps only if the right kernel options unset?

I'm worried about the user experience. Install nixos ... install criu ... doesn't work.

Or ... adding criu to the system packages could cause the option to be enabled. Any thoughts on this (or the other suggestions)?
