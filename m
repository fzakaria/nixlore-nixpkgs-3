From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos-container: use systemd-run instead of nsenter"
Date: Thu, 26 Mar 2020 00:38:07 +0000
Message-ID: <83392.c604162147@nixpkgs.nixlore.dev>
In-Reply-To: <83392@nixpkgs.nixlore.dev>
References: <83392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83392#issuecomment-604162147
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>Please note that I didn't test it sufficiently as I need to build a fresh kernel on latest `release-20.03` to run the tests :sweat_smile: </del>

Tests are passing locally as well :tada:

@GrahamcOfBorg test containers-imperative
