From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_api_core: 1.3.0 -> 1.5.0
Date: Fri, 26 Oct 2018 21:04:24 +0000
Message-ID: <49062.c433542969@nixpkgs.nixlore.dev>
In-Reply-To: <49062@nixpkgs.nixlore.dev>
References: <49062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49062#issuecomment-433542969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49062&attempt_id=399b3df5-8192-492e-9a46-a8d455ff7e53)

Attempted: python2Packages.google_cloud_speech, python2Packages.google_cloud_core, python3Packages.google_cloud_speech, python3Packages.google_cloud_core

Partial log (click to expand)
```
  /nix/store/x28z64f2gfq9x5izg63msc85lgw02plg-python3.6-google-cloud-core-0.28.1/lib/python3.6/site-packages/google/cloud/iam.py:93: DeprecationWarning: Assigning to 'owners' is deprecated.  Replace with 'policy[roles/owner] = members.
    DeprecationWarning)

tests/unit/test_iam.py::TestPolicy::test_viewers_setter
  /nix/store/x28z64f2gfq9x5izg63msc85lgw02plg-python3.6-google-cloud-core-0.28.1/lib/python3.6/site-packages/google/cloud/iam.py:127: DeprecationWarning: Assigning to 'viewers' is deprecated.  Replace with 'policy[roles/viewer] = members.
    DeprecationWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 156 passed, 3 warnings in 1.02 seconds ====================
pytestcachePhase
```
