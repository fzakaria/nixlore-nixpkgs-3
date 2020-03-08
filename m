From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Sun, 08 Mar 2020 19:34:42 +0000
Message-ID: <48434.c596243094@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-596243094
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now both `libusb` and `libusb-compat` are up to date, build directly from source instead of a release tarball and use the official GitHub repo for fetching said sources. I rebased on the current staging again.

This _should_ work, but I didn't manage to build it yet. My server's on it currently, but seeing how many packages I have to build from source this will take some long time.

EDIT: Successfully built both `libusb` and `libusb1` from my nixpkgs branch.
