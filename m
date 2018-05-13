From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: introduce `config.pythonPackageOverrides` for proper overrides
Date: Sun, 13 May 2018 07:09:28 +0000
Message-ID: <40417.r119644943@nixpkgs.nixlore.dev>
In-Reply-To: <40417@nixpkgs.nixlore.dev>
References: <40417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40417#pullrequestreview-119644943
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What did not work? 

The manual explains how a `packageOverrides` (which is indeed NOT the same as one may use for the top-level) can be passed into `python`. This does completely break the current documented and used way of overriding.
