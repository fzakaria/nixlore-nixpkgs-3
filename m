From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.prawcore: 0.15.0 -> 1.0.0
Date: Wed, 24 Oct 2018 07:40:30 +0000
Message-ID: <48967.c432547509@nixpkgs.nixlore.dev>
In-Reply-To: <48967@nixpkgs.nixlore.dev>
References: <48967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48967#issuecomment-432547509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48967&attempt_id=3e11f705-6bdb-45e3-b6f2-56561f4b851a)

Attempted: python36Packages.prawcore

Partial log (click to expand)
```
test_authorize_url__fail_with_token_and_permanent (tests.test_authenticator.UntrustedAuthenticatorTest) ... ok
test_authorize_url__fail_without_redirect_uri (tests.test_authenticator.UntrustedAuthenticatorTest) ... ok
test_authorize_url__token (tests.test_authenticator.UntrustedAuthenticatorTest) ... ok
test_revoke_token (tests.test_authenticator.UntrustedAuthenticatorTest) ... ok

----------------------------------------------------------------------
Ran 90 tests in 0.707s

OK
/nix/store/b4khm9173pvgsdw1b2njfxm333jh34cz-python3.6-prawcore-1.0.0
```
