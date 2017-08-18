From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI build for libgda-5.2.4 broken
Date: Fri, 18 Aug 2017 16:07:08 +0000
Message-ID: <28371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28371
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be seen at https://travis-ci.org/NixOS/nixpkgs/jobs/265852828 the build for libgda-5.2.4 is broken.
I can't reproduce the problem on my Fedora machine with
`nix-build -K -A gnome3.libgda`
so I guess it's a problem within the environment of the CI machine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28371
