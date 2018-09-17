From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: fix build, move expression
Date: Mon, 17 Sep 2018 13:56:04 +0000
Message-ID: <46368.c422026498@nixpkgs.nixlore.dev>
In-Reply-To: <46368@nixpkgs.nixlore.dev>
References: <46368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46368#issuecomment-422026498
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These failures look like they can be hardware-dependent due to different arithmetic precision.
Can you try and disable the test cases that fail on hydra? Let's give that a chance before we disable all checks.
