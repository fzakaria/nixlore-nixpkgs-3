From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_api_core: 1.5.0 -> 1.5.2
Date: Sun, 18 Nov 2018 23:47:26 +0000
Message-ID: <50640.c439737237@nixpkgs.nixlore.dev>
In-Reply-To: <50640@nixpkgs.nixlore.dev>
References: <50640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50640#issuecomment-439737237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50640&attempt_id=0813ea3f-b20b-49a2-b690-352f9adefbc2)

Attempted: python36Packages.google_cloud_core, python36Packages.google_cloud_speech

Partial log (click to expand)
```

tests/unit/test_iam.py::TestPolicy::test_viewers_setter
  /nix/store/lkk4gh12y54srmplrkmxmwndhpazhw9q-python3.6-google-cloud-core-0.28.1/lib/python3.6/site-packages/google/cloud/iam.py:127: DeprecationWarning: Assigning to 'viewers' is deprecated.  Replace with 'policy[roles/viewer] = members.
    DeprecationWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 156 passed, 3 warnings in 1.92 seconds ====================
pytestcachePhase
/nix/store/lkk4gh12y54srmplrkmxmwndhpazhw9q-python3.6-google-cloud-core-0.28.1
/nix/store/954n6r8fb15xgk0xx7f942zyzb21bv0r-python3.6-google-cloud-speech-0.36.0
```
