From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test failures
Date: Tue, 25 Jul 2017 16:17:33 +0000
Message-ID: <27605.c317790291@nixpkgs.nixlore.dev>
In-Reply-To: <27605@nixpkgs.nixlore.dev>
References: <27605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27605#issuecomment-317790291
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that was indeed the evaluation containing the linked log,
here's the specific job:

https://hydra.nixos.org/build/56777957#tabs-summary

Which didn't fail in this evaluation, although looking at the job's history it does seem to be failing sporadically:

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.nat.firewall.x86_64-linux
