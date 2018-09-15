From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: skip flaky os/exec TestExtraFiles
Date: Sat, 15 Sep 2018 22:25:52 +0000
Message-ID: <46706.c421645477@nixpkgs.nixlore.dev>
In-Reply-To: <46706@nixpkgs.nixlore.dev>
References: <46706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46706#issuecomment-421645477
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it also run on `i686-linux`? You might want to run the test `nixos.tests.prometheus.i686-linux` as that one includes `go.i686-linux`. Currently that build always fails, but should succeed with this PR.

https://hydra.nixos.org/job/nixos/release-18.09/nixos.tests.prometheus.i686-linux
