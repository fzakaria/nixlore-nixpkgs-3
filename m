From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix imperative containers
Date: Wed, 21 Aug 2019 07:21:00 +0000
Message-ID: <67179.c523331291@nixpkgs.nixlore.dev>
In-Reply-To: <67179@nixpkgs.nixlore.dev>
References: <67179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67179#issuecomment-523331291
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome!

Looks like the test succeeds now, but I think something is broken related to container shutdown. Compare these logs from this PR and current unstable respectively.

I've included everything from the last `nixos-container destroy foo`: https://gist.github.com/srhb/5355fd5b2970bf86596f6373530ba951
