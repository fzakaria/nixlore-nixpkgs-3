From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Enable testing in core scientific python libraries and move to github as src
Date: Wed, 24 Jul 2019 19:32:10 +0000
Message-ID: <65344.c514768851@nixpkgs.nixlore.dev>
In-Reply-To: <65344@nixpkgs.nixlore.dev>
References: <65344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65344#issuecomment-514768851
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) sounds good to me.
2) when asking how much time can be spend on tests, ask yourself, how important is this package compared to the other packages we have and for how many people? What we want with these tests are basically sanity checks to see that we packaged things correctly. We should not run exhaustive test suites that contain tests for very specific issues.
