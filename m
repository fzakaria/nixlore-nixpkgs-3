From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: check alertmanager configuration
Date: Sat, 17 Nov 2018 22:27:01 +0000
Message-ID: <49756.c439652131@nixpkgs.nixlore.dev>
In-Reply-To: <49756@nixpkgs.nixlore.dev>
References: <49756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49756#issuecomment-439652131
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to contain the test for alertmanager. Since the empty alertmanager is not valid according to `amtool` I also changed the modules to requie either `configuration` or `configText` to be set.

cc @WilliButz
