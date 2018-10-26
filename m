From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_api_core: 1.3.0 -> 1.5.0
Date: Fri, 26 Oct 2018 21:03:37 +0000
Message-ID: <49062.c433542798@nixpkgs.nixlore.dev>
In-Reply-To: <49062@nixpkgs.nixlore.dev>
References: <49062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49062#issuecomment-433542798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49062&attempt_id=202eb43f-944e-4040-9580-c3e6aab5d472)

Attempted: python2Packages.google_cloud_speech, python2Packages.google_cloud_core, python3Packages.google_cloud_speech, python3Packages.google_cloud_core

Partial log (click to expand)
```
  /nix/store/z42zb3bzqx5ynh8rg15whyg47xqznxwp-python3.6-google-cloud-core-0.28.1/lib/python3.6/site-packages/google/cloud/iam.py:127: DeprecationWarning: Assigning to 'viewers' is deprecated.  Replace with 'policy[roles/viewer] = members.
    DeprecationWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 156 passed, 3 warnings in 1.84 seconds ====================
pytestcachePhase
/nix/store/dankm1p6vkr9rj65pfhqyl0v7y236qks-python2.7-google-cloud-speech-0.35.0
/nix/store/nvavwkbysr0408xy9bz3rb2ahwk4va7l-python2.7-google-cloud-core-0.28.1
/nix/store/s8azbvfyb45xzynnnhfigk8qv10zi73l-python3.6-google-cloud-speech-0.35.0
/nix/store/z42zb3bzqx5ynh8rg15whyg47xqznxwp-python3.6-google-cloud-core-0.28.1
```
