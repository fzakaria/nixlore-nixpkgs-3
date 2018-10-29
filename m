From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: give details on test failure
Date: Mon, 29 Oct 2018 09:25:19 +0000
Message-ID: <49378.r169206956@nixpkgs.nixlore.dev>
In-Reply-To: <49378@nixpkgs.nixlore.dev>
References: <49378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49378#pullrequestreview-169206956
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding that code into the build expression feels superfluous to be. Just run `nix-build` with the `--keep-failed` option, and then it's possible to inspect any of those log files to heart's content.
