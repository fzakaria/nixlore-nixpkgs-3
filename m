From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astropy: Disable tests
Date: Mon, 16 Sep 2019 19:58:02 +0000
Message-ID: <68687.r288864676@nixpkgs.nixlore.dev>
In-Reply-To: <68687@nixpkgs.nixlore.dev>
References: <68687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68687#pullrequestreview-288864676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried tackling this myself, but disabling seems to the be by far the easiest approach because:
  - This package propagates pytest
  - Another package `pytest-astropy` needs to have the same version of pytest

I say just re-enable when they support pytest5

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
