From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-simple-captcha: init at 0.5.6
Date: Wed, 25 Dec 2019 00:25:43 +0000
Message-ID: <64523.c568813807@nixpkgs.nixlore.dev>
In-Reply-To: <64523@nixpkgs.nixlore.dev>
References: <64523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64523#issuecomment-568813807
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MrMebelMan Did you ever manage to get the tests to pass? For me they don't.

The trick for fetching the sources from PyPI is specifiying a custom extension as for whatever reason the sources are only available as zip.

I took the liberty to adapt your nix expression at https://github.com/schmittlauch/nixpkgs/commit/708d6bebd740b75dd3e94e16e6b4e8dd69bfa23f .
But as already written the test do not pass yet. We should join forces on tackling that issue.
