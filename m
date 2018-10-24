From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.chameleon: 2.25 -> 3.5
Date: Wed, 24 Oct 2018 17:53:25 +0000
Message-ID: <49057.c432762933@nixpkgs.nixlore.dev>
In-Reply-To: <49057@nixpkgs.nixlore.dev>
References: <49057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49057#issuecomment-432762933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49057&attempt_id=8e377bd8-6f09-4b05-b333-3ba4b4e3cf25)

Attempted: python36Packages.chameleon

Partial log (click to expand)
```
test_unicode_decode_error (chameleon.tests.test_templates.ZopePageTemplatesTest) ... ok
test_utf8_encoded (chameleon.tests.test_templates.ZopePageTemplatesTest) ... ok
test_pt_files (chameleon.tests.test_templates.ZopeTemplatesTestSuite) ... ok
test_txt_files (chameleon.tests.test_templates.ZopeTemplatesTestSuite) ... ok

----------------------------------------------------------------------
Ran 78 tests in 10.632s

OK
/nix/store/7lapzcm3x3qq8lfla7wf1f8h6dqpk2lk-python3.6-Chameleon-3.5
```
