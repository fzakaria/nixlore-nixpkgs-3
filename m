From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 2 weeks
Date: Thu, 10 Oct 2019 16:54:04 +0000
Message-ID: <70732.c540676924@nixpkgs.nixlore.dev>
In-Reply-To: <70732@nixpkgs.nixlore.dev>
References: <70732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70732#issuecomment-540676924
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-unstable is blocked by busybox not building in stdenvBootstrapTools: https://hydra.nixos.org/build/102298542

Looks like 5ea4c9184bc041707483803595a9c767181b6018 reintroduced something which was previously reverted in 64d821d9f4256fbf1215beaed27f30959d4cca39. I'm able to build stedenvBootstrapTools without 5ea4c9184bc041707483803595a9c767181b6018 at least.
