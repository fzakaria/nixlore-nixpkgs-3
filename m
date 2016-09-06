From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5Full broken on master and release-16.09
Date: Tue, 06 Sep 2016 16:34:37 +0000
Message-ID: <18367.c245009725@nixpkgs.nixlore.dev>
In-Reply-To: <18367@nixpkgs.nixlore.dev>
References: <18367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18367#issuecomment-245009725
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a multiple-outputs issue (there is no "bin/qmake" here):

```
$ ls -l /nix/store/pjw2nfhk6plffb1imyznnjbsq4sfvv4l-qtbase-5.6.1-1/
total 8
dr-xr-xr-x 3 root root 4096 jan.   1  1970 lib
dr-xr-xr-x 3 root root 4096 jan.   1  1970 share
```
