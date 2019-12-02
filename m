From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fplll: 5.2.1 -> 5.3.0, python.pkgs.fpylll: 0.4.1dev -> 0.5.0dev
Date: Mon, 02 Dec 2019 11:54:42 +0000
Message-ID: <74372.c560364543@nixpkgs.nixlore.dev>
In-Reply-To: <74372@nixpkgs.nixlore.dev>
References: <74372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74372#issuecomment-560364543
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay the fpylll build succeeds now. There is one transient test issue (https://github.com/fplll/fpylll/issues/161) that I've skipped for now. We should give upstream a couple of days to react to that before merging.

I haven't run `nix-review` yet.
