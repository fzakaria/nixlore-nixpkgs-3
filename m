From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package: update vdirsyncer to account for the new rust dependancy
Date: Mon, 25 Dec 2017 13:56:52 +0000
Message-ID: <33050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33050
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am having some issues with vdirsyncer https://github.com/pimutils/vdirsyncer/issues/691, the author asked me to test the latest version so I looked into upgrading the package but the setup.py seems to compile a rust shared library so I am not sure how to tackle that (and I don't know rust):
https://github.com/pimutils/vdirsyncer/blob/master/setup.py#L41

I believe it would be best if nix could build the rust dependancy separately but I am not sure enough to actually ask vdirsyncer author  to change that just for nixos.

@matthiasbeyer @jgeerds

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33050
