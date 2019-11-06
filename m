From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: disable tests for now since they timeout
Date: Wed, 06 Nov 2019 21:37:17 +0000
Message-ID: <72925.c550511517@nixpkgs.nixlore.dev>
In-Reply-To: <72925@nixpkgs.nixlore.dev>
References: <72925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72925#issuecomment-550511517
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please backport with `git cherry-pick -x 7456f19b40ddd9008275e75c9258e9c3bad38f66` onto the release-19.09  branch and send a PR :)
