From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_api_core: 1.3.0 -> 1.5.0
Date: Fri, 26 Oct 2018 21:04:49 +0000
Message-ID: <49062.c433543059@nixpkgs.nixlore.dev>
In-Reply-To: <49062@nixpkgs.nixlore.dev>
References: <49062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49062#issuecomment-433543059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49062&attempt_id=4bb34e8c-406e-4472-98d0-98aa68f9e269)

Attempted: python2Packages.google_cloud_speech, python2Packages.google_cloud_core, python3Packages.google_cloud_speech, python3Packages.google_cloud_core

Partial log (click to expand)
```
  /nix/store/im1mvwmd2syb2l9ngl4wlfcvfzypfkgq-python3.6-google-cloud-core-0.28.1/lib/python3.6/site-packages/google/cloud/iam.py:127: DeprecationWarning: Assigning to 'viewers' is deprecated.  Replace with 'policy[roles/viewer] = members.
    DeprecationWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 156 passed, 3 warnings in 3.41 seconds ====================
pytestcachePhase
/nix/store/mvmgiaxadp28zbwiyw2j0laf3sf5a5yz-python2.7-google-cloud-speech-0.35.0
/nix/store/bba6wcnxiydapaabarai9dnidkzfhi57-python2.7-google-cloud-core-0.28.1
/nix/store/wp8yzh9qvhnpwq83j1zb0zjwx4ih02x9-python3.6-google-cloud-speech-0.35.0
/nix/store/im1mvwmd2syb2l9ngl4wlfcvfzypfkgq-python3.6-google-cloud-core-0.28.1
```
