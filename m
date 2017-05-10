From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Wed, 10 May 2017 06:46:49 +0000
Message-ID: <25658.c300391237@nixpkgs.nixlore.dev>
In-Reply-To: <25658@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#issuecomment-300391237
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added `octavius` (see 0a4da64cadc1d2b4166ed50559acf07e51e6d425).

Can you find a sane name for `newBuildOcamlJane`? In particular, “build” in nixpkgs usually refers to “actually building the package (e.g. compiling it)” (dixit the [manual](http://nixos.org/nixpkgs/manual/#build-phase)).
