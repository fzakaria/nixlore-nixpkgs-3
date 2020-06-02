From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu_test: disable features that are not needed for tests (closure 641 -> 335.3M)
Date: Tue, 02 Jun 2020 07:59:15 +0000
Message-ID: <49403.c637363783@nixpkgs.nixlore.dev>
In-Reply-To: <49403@nixpkgs.nixlore.dev>
References: <49403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49403#issuecomment-637363783
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, awesome. I see this PR for the first time right now. Why wasn't it merged earlier? Was the difficulty of testing if the change breaks any existing tests a/the problem?

No, the problem was that people want to see the GTK window when interactively debugging (via `result/bin/nixos-run-vms`, and maybe also via the test driver), but there's currently no way to distinguish.
