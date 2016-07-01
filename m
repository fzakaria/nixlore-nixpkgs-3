From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg 3 by default
Date: Fri, 01 Jul 2016 22:20:45 +0000
Message-ID: <16632.c230059734@nixpkgs.nixlore.dev>
In-Reply-To: <16632@nixpkgs.nixlore.dev>
References: <16632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16632#issuecomment-230059734
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I meant I don't know what's the amount of transitive dependencies rebuilt as result of this PR

Exactly 108.
I diffed `nix-env -f ~/nixpkgs -qaP --drv-path` before and after and created a hydra build release for those packages with the changes on the headcounter hydra.
