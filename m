From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk-222.0.0: "The signurl command requires the pyopenssl library"
Date: Tue, 07 Jun 2022 16:07:02 +0000
Message-ID: <67094.c1148872320@nixpkgs.nixlore.dev>
In-Reply-To: <67094@nixpkgs.nixlore.dev>
References: <67094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67094#issuecomment-1148872320
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's probably caused by https://github.com/NixOS/nixpkgs/commit/8b535fb1f325d9abd01d602a4d76d0aec7eeb91f, which replaced `pyopenssl` with `openssl` in `pythonEnv`.
There's a comment about this change in the PR: https://github.com/NixOS/nixpkgs/pull/141773
