From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyqt4 and pyqt5 do not build
Date: Sat, 03 Sep 2016 14:38:15 +0000
Message-ID: <18250.c244550029@nixpkgs.nixlore.dev>
In-Reply-To: <18250@nixpkgs.nixlore.dev>
References: <18250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18250#issuecomment-244550029
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I wonder how this could have happened

```
$ ls -l /nix/store/09lxdjqjf1hl4qa77mk0y938ya55vb6k-python2.7-PyQt-x11-gpl-4.11.3/nix-support/
total 4
lrwxrwxrwx 1 nixbld1 nixbld 114 Sep  3 15:11 propagated-native-build-inputs -> /nix/store/8dnkkcqghp92ylvnhqnk3pi1dyq51a7m-python2.7-dbus-python-1.2.4/nix-support/propagated-native-build-inputs
```
