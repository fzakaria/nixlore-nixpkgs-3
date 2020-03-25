From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Introduce nix.buildLocation option
Date: Wed, 25 Mar 2020 11:04:50 +0000
Message-ID: <83166.c603778555@nixpkgs.nixlore.dev>
In-Reply-To: <83166@nixpkgs.nixlore.dev>
References: <83166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83166#issuecomment-603778555
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I see, but anyway it not solve  memory vs swap usage here.  Ideally would be nice to have ability to "annotate" derivation by some labels, (which should not  affect purity/cache), but suggest nix to pick better builder (or builder options -- like spool dir/cpu cores/memory/time limits, etc)
