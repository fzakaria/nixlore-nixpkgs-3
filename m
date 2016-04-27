From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betamax: Disable tests
Date: Wed, 27 Apr 2016 17:58:50 +0000
Message-ID: <15037.c215171917@nixpkgs.nixlore.dev>
In-Reply-To: <15037@nixpkgs.nixlore.dev>
References: <15037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15037#issuecomment-215171917
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems a bunch of tests fail because they need network access. You can disable the specific tests (often you can use a special pytest option for that). Or, simply disable all tests. The former is preferred.

Reverting is quite a drastic step.
