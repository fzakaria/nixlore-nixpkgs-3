From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "coqPackages.{ssreflect,mathcomp}: 1.6.1 -> 1.6.4"
Date: Tue, 07 Nov 2017 18:55:43 +0000
Message-ID: <31368.c342584839@nixpkgs.nixlore.dev>
In-Reply-To: <31368@nixpkgs.nixlore.dev>
References: <31368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31368#issuecomment-342584839
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me just say that I find such a quick merge of a PR rude to say the least. Then I will add that I am completely puzzled to see that the Coq sub-community of Nix is so tightly attached to totally outdated and unsupported versions whereas the rest of the community tries to have only one version of a given package unless there is a good reason to. That math-comp maintainers decided to drop support for 8.4 should be telling you something on how it's time to move on. Personally I vote for the full removal of `coqPackages_8_4`.
