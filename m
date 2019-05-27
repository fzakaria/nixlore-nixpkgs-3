From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbox doesn't use a hash to verify its installer download
Date: Mon, 27 May 2019 05:24:59 +0000
Message-ID: <62108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62108
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using fetchurl to download the Dropbox installer along with a hash of the installer would be nice, because it would help verify that the installer being used is what the packagers intended on using.

Is there some reason not to do this? Like, maybe Dropbox regularly replaces the binary at a certain URL.

ref https://github.com/NixOS/nixpkgs/blob/d5dbfad91add6a0e51fd7619322b5382b8ad7074/pkgs/applications/networking/dropbox/default.nix#L17

@siddharthist @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62108
