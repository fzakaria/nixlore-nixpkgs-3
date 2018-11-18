From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_api_core: 1.5.0 -> 1.5.2
Date: Sun, 18 Nov 2018 23:48:35 +0000
Message-ID: <50640.c439737312@nixpkgs.nixlore.dev>
In-Reply-To: <50640@nixpkgs.nixlore.dev>
References: <50640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50640#issuecomment-439737312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50640&attempt_id=d17f8ea6-5250-40d9-9007-23556f724d43)

Attempted: python36Packages.google_cloud_core, python36Packages.google_cloud_speech

Partial log (click to expand)
```

tests/unit/test_iam.py::TestPolicy::test_viewers_setter
  /nix/store/4csls2qb74pgaplrbgp3s551yz77rrsy-python3.6-google-cloud-core-0.28.1/lib/python3.6/site-packages/google/cloud/iam.py:127: DeprecationWarning: Assigning to 'viewers' is deprecated.  Replace with 'policy[roles/viewer] = members.
    DeprecationWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 156 passed, 3 warnings in 3.42 seconds ====================
pytestcachePhase
/nix/store/4csls2qb74pgaplrbgp3s551yz77rrsy-python3.6-google-cloud-core-0.28.1
/nix/store/byfbvpx80v5lcir7nn8591asc2c3h7qp-python3.6-google-cloud-speech-0.36.0
```
