From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Thu, 01 Mar 2018 14:26:58 +0000
Message-ID: <36121.c369607986@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369607986
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Okay, I've added a dependency on `darwin.shell_cmds`.  I think this actually may fix the build on `darwin` but I don't have a machine to test it on.  Maybe we can try GrahamcOfBorg?

If it fails, I'll revert and change the `meta.platforms` instead.
