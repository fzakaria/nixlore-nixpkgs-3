From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Wed, 14 Nov 2018 05:32:43 +0000
Message-ID: <50342.c438543196@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#issuecomment-438543196
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sanity-check: all four should eval & pass.

@GrahamcOfBorg build opensmtpd
@GrahamcOfBorg test opensmtpd
@GrahamcOfBorg build nixosTests.opensmtpd
@GrahamcOfBorg build opensmtpd.tests
