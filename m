From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NetServerSSPrefork: init at 0.06pre
Date: Wed, 14 Oct 2020 03:58:17 +0000
Message-ID: <56267.r507976744@nixpkgs.nixlore.dev>
In-Reply-To: <56267@nixpkgs.nixlore.dev>
References: <56267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56267#pullrequestreview-507976744
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks OK in principle, but would like a few changes:

EDIT: My main concern is adding it to `propagatedBuildInputs` for `Starman` and the effects (if any) this might have on `hydra`.
