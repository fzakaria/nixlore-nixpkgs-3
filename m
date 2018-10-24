From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.twilio: 6.8.0 -> 6.19.1
Date: Wed, 24 Oct 2018 04:30:31 +0000
Message-ID: <48940.c432509087@nixpkgs.nixlore.dev>
In-Reply-To: <48940@nixpkgs.nixlore.dev>
References: <48940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48940#issuecomment-432509087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48940&attempt_id=39e1d077-a805-4366-a08f-d576567d8d5c)

Attempted: python36Packages.twilio

Partial log (click to expand)
```
test_fetch_response (tests.integration.voice.v1.voice_permission.test_country.CountryTestCase) ... ok
test_list_request (tests.integration.voice.v1.voice_permission.test_country.CountryTestCase) ... ok
test_read_us_response (tests.integration.voice.v1.voice_permission.test_country.CountryTestCase) ... ok
test_create_request (tests.integration.voice.v1.voice_permission.test_bulk_country_update.BulkCountryUpdateTestCase) ... ok
test_create_response (tests.integration.voice.v1.voice_permission.test_bulk_country_update.BulkCountryUpdateTestCase) ... ok

----------------------------------------------------------------------
Ran 2505 tests in 8.284s

OK
```
