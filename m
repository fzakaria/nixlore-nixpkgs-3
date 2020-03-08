From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Sun, 08 Mar 2020 22:19:51 +0000
Message-ID: <48434.c596259511@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-596259511
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would you want to build from git checkout instead of the release tarball? I don't think we want this.

The idea was to replace the sourceforge release tarball with the github release tarball, not to replace the tarball with the git checkout.

Drop the aa63d51a34d0b171516227f945209f0c5b559d62 commit from the PR, but you can keep the `dontDisableStatic = withStatic;` refactor.
