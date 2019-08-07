From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting CPU freq has no effect
Date: Wed, 07 Aug 2019 16:27:16 +0000
Message-ID: <66278.c519171649@nixpkgs.nixlore.dev>
In-Reply-To: <66278@nixpkgs.nixlore.dev>
References: <66278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66278#issuecomment-519171649
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a kind of problems we want to solve in Nixpkgs (currently). It's hardware, it may work, it may not.

I've had once built a NixOS module for managing this pstate frequency (https://github.com/NixOS/nixos-hardware/pull/101/files#diff-b3acb2a24fc098d15130f0261a43ed78R7). It worked for me.
