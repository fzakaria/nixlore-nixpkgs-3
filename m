From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: fix build by disabling static linking
Date: Tue, 24 Sep 2019 01:36:13 +0000
Message-ID: <69311.c534349808@nixpkgs.nixlore.dev>
In-Reply-To: <69311@nixpkgs.nixlore.dev>
References: <69311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69311#issuecomment-534349808
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liff Thanks for creating this PR.  Your solution here is correct.

I've confirmed that `hadolint` is able to be compiled.

@peti This should be ready to merge in.
