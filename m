From: "ozanvos" <ozanvos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Thrust 0.7.6
Date: Fri, 10 Apr 2015 21:52:03 +0000
Message-ID: <5838.c91702856@nixpkgs.nixlore.dev>
In-Reply-To: <5838@nixpkgs.nixlore.dev>
References: <5838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5838#issuecomment-91702856
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I've only just gotten around to testing this with an up-to-date NixOS installation (I couldn't upgrade my system for some reason).  It took me an unreasonable amount of time to test it (sorry about that) but I can't reproduce the segfault with the fresh installation. 

The problem might be that I'd only tested the one-liner with zsh. In bash no window appears (but I don't get a segfault either).
