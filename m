From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Wed, 08 Nov 2017 21:24:39 +0000
Message-ID: <29392.c342964724@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-342964724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg It seems to be somewhat random. [This branch](https://github.com/jtojnar/nixpkgs/tree/deja-dup-rpath-broken) is broken for me, while [this one](https://github.com/jtojnar/nixpkgs/tree/deja-dup-rpath) works. Probably because the the patchelf setup hook frees some space during shrinking.

Edit: [here](https://github.com/jtojnar/nixpkgs/tree/deja-dup-rpath-wrapped) is one without the rpath fumbling for comparison.
