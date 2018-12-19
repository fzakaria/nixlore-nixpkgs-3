From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Wed, 19 Dec 2018 19:32:14 +0000
Message-ID: <52439.c448716752@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-448716752
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, when I then build again the segfault disappears and I have a successful build:

This part is still utmost suspicious (it happens to me reliably as well).

Doing `rm dist/build/doc-images-opencv/doc-images-opencv-tmp/Main.o` and building again re-triggers the segfault.
