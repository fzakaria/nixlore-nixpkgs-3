From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: tag all channel releases in nixpkgs-channels repo (example: nixos-unstable-20160122-1505)
Date: Fri, 22 Jan 2016 16:11:58 +0000
Message-ID: <12548.c173964421@nixpkgs.nixlore.dev>
In-Reply-To: <12548@nixpkgs.nixlore.dev>
References: <12548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12548#issuecomment-173964421
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat,

> BTW note that git (command behavior) half-assumes that tags never move.

Right, that's why it makes sense to have `nixos-unstable` be a branch and `nixos-unstable-YYYYMMDD-HHMM` be an immutable tag.
