From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi browser (chromium) unable to use pepperFlash and widevine plugins
Date: Fri, 24 May 2024 03:12:41 +0000
Message-ID: <45947.c2128432833@nixpkgs.nixlore.dev>
In-Reply-To: <45947@nixpkgs.nixlore.dev>
References: <45947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45947#issuecomment-2128432833
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is anything actionable left.

Both `vivaldi` and `chromium` had major DRM package refactors/improvements since this issue has been opened in 2018.

Additionally, `pepperFlash` and `enablePepperPDF` have long been removed from nixpkgs.

And I am genuinely confused why this issue talks about `vivaldi` but then continues on to use `programs.chromium` and `chromium` options in `nixpkgs.config` (?).

Closing.
