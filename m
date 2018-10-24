From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.chameleon: 2.25 -> 3.5
Date: Wed, 24 Oct 2018 17:52:33 +0000
Message-ID: <49057.c432762603@nixpkgs.nixlore.dev>
In-Reply-To: <49057@nixpkgs.nixlore.dev>
References: <49057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49057#issuecomment-432762603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49057&attempt_id=054bac86-5f67-47b3-aab6-251ddedd32f7)

Attempted: python36Packages.chameleon

Partial log (click to expand)
```
test_utf8_encoded (chameleon.tests.test_templates.ZopePageTemplatesTest) ... ok
test_pt_files (chameleon.tests.test_templates.ZopeTemplatesTestSuite) ... ok
test_txt_files (chameleon.tests.test_templates.ZopeTemplatesTestSuite) ... ok
test_sample_files (chameleon.tests.test_tokenizer.TokenizerTest) ... ok
test_token (chameleon.tests.test_tokenizer.TokenizerTest) ... ok

----------------------------------------------------------------------
Ran 78 tests in 2.199s

OK
```
