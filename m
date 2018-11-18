From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.twilio: 6.19.1 -> 6.19.2
Date: Sun, 18 Nov 2018 11:48:14 +0000
Message-ID: <50577.c439686812@nixpkgs.nixlore.dev>
In-Reply-To: <50577@nixpkgs.nixlore.dev>
References: <50577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50577#issuecomment-439686812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50577&attempt_id=06dd3e2f-41e5-4705-90f8-eb5e0cb35b33)

Attempted: python36Packages.twilio

Partial log (click to expand)
```
test_list_request (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok
test_read_empty_response (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok
test_read_full_response (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok
test_update_request (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok
test_update_response (tests.integration.accounts.v1.credential.test_aws.AwsTestCase) ... ok

----------------------------------------------------------------------
Ran 2507 tests in 9.362s

OK
```
