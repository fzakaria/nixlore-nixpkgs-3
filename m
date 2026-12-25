From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: 2.7.2 -> 3.1.2; python3Packages.wgpu: 0.32.0 -> 0.33.0
Date: Fri, 25 Dec 2026 19:55:05 +0000
Message-ID: <607278.c8075094395@nixpkgs.nixlore.dev>
In-Reply-To: <607278@nixpkgs.nixlore.dev>
References: <607278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607278#issuecomment-8075094395
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@GaetanLepage](https://github.com/GaetanLepage)
> 
> @pytest.mark.skipif(not os.getenv("CI"), reason="Not on CI")
> def test_that_we_are_on_lavapipe():
>     print(adapter_summary)
>     assert is_lavapipe
>     assert False
> 
> can be skipped. LGTM otherwise

What do you mean? It doesn't fail, right?
