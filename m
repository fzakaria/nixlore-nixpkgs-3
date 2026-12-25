From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: 2.7.2 -> 3.1.2; python3Packages.wgpu: 0.32.0 -> 0.33.0
Date: Fri, 25 Dec 2026 18:54:43 +0000
Message-ID: <607278.c8073951736@nixpkgs.nixlore.dev>
In-Reply-To: <607278@nixpkgs.nixlore.dev>
References: <607278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607278#issuecomment-8073951736
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225185443.4KSHaYl6LBSdECaiIxK9i5e2SwYx04yFezMrHAdYLAE@z>

@GaetanLepage 
```py
@pytest.mark.skipif(not os.getenv("CI"), reason="Not on CI")
def test_that_we_are_on_lavapipe():
    print(adapter_summary)
    assert is_lavapipe
```
can be skipped. LGTM otherwise
