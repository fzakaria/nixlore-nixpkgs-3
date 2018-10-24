From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.twilio: 6.8.0 -> 6.19.1
Date: Wed, 24 Oct 2018 04:30:11 +0000
Message-ID: <48940.c432509035@nixpkgs.nixlore.dev>
In-Reply-To: <48940@nixpkgs.nixlore.dev>
References: <48940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48940#issuecomment-432509035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48940&attempt_id=26c547e7-3642-4d39-a323-a1ef8dc5eefe)

Attempted: python36Packages.twilio

Partial log (click to expand)
```
test_list_request (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok
test_read_empty_response (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok
test_read_full_response (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok
test_update_request (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok
test_update_response (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok

----------------------------------------------------------------------
Ran 2505 tests in 9.322s

OK
```
