From: "winterdeaf" <winterdeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] virtualbox: 6.0.14 -> 6.1.4
Date: Sun, 22 Mar 2020 19:52:04 +0000
Message-ID: <82693.c602262870@nixpkgs.nixlore.dev>
In-Reply-To: <82693@nixpkgs.nixlore.dev>
References: <82693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82693#issuecomment-602262870
X-GitHub-Login: winterdeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress report: I cannot run nixpkgs-review because I don't have enough disk space right now to download all the derivations (even after a nix-collect-garbage -d). It should succeed, if anyone has time feel free to run it and post the results.
Also, a test is failing (starting a VM times out), but I'm struggling to understand why. I just noticed it was failing on master, too, but I somehow missed it at the time of my first pull request.
