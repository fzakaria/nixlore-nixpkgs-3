From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `pkgconfig` reference for `emacs-packages.nix`
Date: Wed, 11 Oct 2017 11:00:59 +0000
Message-ID: <30279.c335774082@nixpkgs.nixlore.dev>
In-Reply-To: <30279@nixpkgs.nixlore.dev>
References: <30279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30279#issuecomment-335774082
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builds fail to find `pkgconfig` and complain, but happen to build.
After fixing a few cases where failure to find pkgconfig lead to failed
build, I decided to fix the two remaining cases before I forget why this
situation has appeared.
