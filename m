From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE is slow and missing icons in current unstable channel
Date: Thu, 19 May 2016 19:54:47 +0000
Message-ID: <15174.c220434204@nixpkgs.nixlore.dev>
In-Reply-To: <15174@nixpkgs.nixlore.dev>
References: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174#issuecomment-220434204
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested: 16.09.git.f8177f7M (Flounder)
(I didn't wait for a hydra :P took 38 hours of compilation total)

This seems mostly fixed, except, what you see here:
![iconvirtualbox_nixos2_19_05_2016_22_42_03](https://cloud.githubusercontent.com/assets/19384416/15407560/2ccf3820-1e14-11e6-9f33-c4830b2dfe50.png)
![iconvirtualbox_nixos2_19_05_2016_22_41_40](https://cloud.githubusercontent.com/assets/19384416/15407564/2d2c0618-1e14-11e6-8474-3021e159b09d.png)
![iconvirtualbox_nixos2_19_05_2016_22_41_28](https://cloud.githubusercontent.com/assets/19384416/15407565/2d2c84bc-1e14-11e6-918f-8005d1647ed2.png)
![iconvirtualbox_nixos2_19_05_2016_22_41_10](https://cloud.githubusercontent.com/assets/19384416/15407562/2ced9450-1e14-11e6-8c61-38adbbfb7268.png)
![iconsvirtualbox_nixos2_19_05_2016_22_39_20](https://cloud.githubusercontent.com/assets/19384416/15407563/2d18c1de-1e14-11e6-8562-83988b271894.png)

aaaaand, this show-stopper for me https://github.com/NixOS/nixpkgs/issues/15474

see, pavu seems okay, @andrewrk :
![pavuvirtualbox_nixos2_19_05_2016_22_53_30](https://cloud.githubusercontent.com/assets/19384416/15407642/a3d9570c-1e14-11e6-861f-0c04641ab7be.png)
