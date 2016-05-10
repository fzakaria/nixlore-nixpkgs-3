From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened since 32b7b0009 that made my graphics awefully slow
Date: Tue, 10 May 2016 18:33:10 +0000
Message-ID: <15352.c218248905@nixpkgs.nixlore.dev>
In-Reply-To: <15352@nixpkgs.nixlore.dev>
References: <15352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15352#issuecomment-218248905
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git diff 32b7b0009f168cb7e020d297c2f336ef352e9ec1..7465bcd67a2177c63adeec66398b1b581260b31e -- pkgs/os-specific/linux/ati-drivers/default.nix`

tells me that there is a diff in `nixpkgs/os-specific/linux/ati-drivers/default.nix`, but it doesn't look that suspicious.

Here are the commits which changed things in this file:
- 5d52f5542604fad210a1b16484f31d2f8bb5ed39
- 40ef23e7ed521abb7161dde01806ca62c9ed25ba
- 5a6a8213ebefade42f08bfba9ec94652631e0eb1
- 474f921bacefadaa7f123f7531adfa86062f4b0d
- 1894615f64502d66c2f5c4ad85e8ee50ee75cbf7
- ae74c356d94b795eb07dfe9978788b49b70f5959

(via `git log 32b7b0009f168cb7e020d297c2f336ef352e9ec1..7465bcd67a2177c63adeec66398b1b581260b31e -- pkgs/os-specific/linux/ati-drivers/default.nix`)

---

pinging the contributors from the commits listed above. @vcunat @dezgeg
