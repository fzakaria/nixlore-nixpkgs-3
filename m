From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unneeded dependencies of virtmanager
Date: Fri, 19 Jan 2018 12:04:29 +0000
Message-ID: <34043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [0.10.0](https://github.com/virt-manager/virt-manager/blob/master/NEWS.md#release-0100-june-19-2013), virtmanager no longer depends on pygtk; it is still listed in the dependencies though. Actually, most of the propagated dependencies are not mentioned anywhere in the virt-manager source code.

https://github.com/NixOS/nixpkgs/blob/899714ae964c3e446c2de081bf007ef238c9f3d6/pkgs/applications/virtualization/virt-manager/default.nix#L30-L35

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34043
