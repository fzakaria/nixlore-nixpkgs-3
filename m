From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: install pkg_config files on darwin
Date: Wed, 28 Feb 2018 20:48:51 +0000
Message-ID: <35349.c369377668@nixpkgs.nixlore.dev>
In-Reply-To: <35349@nixpkgs.nixlore.dev>
References: <35349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35349#issuecomment-369377668
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lnl7 The pkg-config files are now installed in the installs- which is great. But I now realize that the headers are not being installed correctly in /include. Could you apply this small patch to this PR (alternatively I can open a new PR but hoping this will be easier especially onto staging).

Branch: https://github.com/matthewbauer/nixpkgs/tree/qt5-darwin-pkgconfig-2
Commit: d2421964c16aeecad4840cc92b4bf517dbee0116
