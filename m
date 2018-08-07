From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra evals of nixpkgs:trunk take over 5 hours
Date: Tue, 07 Aug 2018 00:05:50 +0000
Message-ID: <44574.c410890608@nixpkgs.nixlore.dev>
In-Reply-To: <44574@nixpkgs.nixlore.dev>
References: <44574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44574#issuecomment-410890608
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is caused by a nixpkgs commit, and `nixpkgs:trunk` and `nixos:trunk-combined` have the same culprit, it would have to be in the diff of 65c43b4...2428f5d, which isn't too large. I've taken a quick look, but it seems rather innocuous.
