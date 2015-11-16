From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add help flag to nix-prefetch-git
Date: Mon, 16 Nov 2015 11:07:56 +0000
Message-ID: <10998.c156996318@nixpkgs.nixlore.dev>
In-Reply-To: <10998@nixpkgs.nixlore.dev>
References: <10998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10998#issuecomment-156996318
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the output from `fetchgit` not a fixed-output derivation, i.e. one that does not depend on its builder? As long as the hash of the expected output doesn't change, there should be no reason to re-fetch it.
