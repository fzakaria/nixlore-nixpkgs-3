From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Tue, 16 Feb 2016 17:59:04 +0000
Message-ID: <11254.c184801085@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-184801085
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is working and ready for review.
The test results are in the PR description, and there were no issues during the tests.
(all the input methods were tested with Japanese and Korean engines).

@lamudri I made a few trivial changes to `ibus-table` and `ibus-table-other`, could you check that they work as intended?

cc potential reviewers:
@gebner ibus maintainer
@iyzsong fcitx maintainer
@wavewave nabi maintainer
@taku0 uim main commiter
@nbp
