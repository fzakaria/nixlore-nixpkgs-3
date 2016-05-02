From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidinet: 0.2.1 -> 0.4.1
Date: Mon, 02 May 2016 09:04:21 +0000
Message-ID: <15138.c216160812@nixpkgs.nixlore.dev>
In-Reply-To: <15138@nixpkgs.nixlore.dev>
References: <15138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15138#issuecomment-216160812
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Travis errors seems to be related:

```
checking for qmake-qt5... no
checking for qmake... /usr/bin/qmake
configure: error: qmake-qt5 not found in current PATH. Maybe QT development environment isn't available. (qt5-devel)
builder for ‘/nix/store/c6i6ph103j5hscshnhha82xj2j0w93wk-qmidinet-0.4.0.drv’ failed with exit code 1
error: build of ‘/nix/store/c6i6ph103j5hscshnhha82xj2j0w93wk-qmidinet-0.4.0.drv’ failed
The invocation of "nix-build -A QmidiNet /home/travis/.nox/nixpkgs" failed
```
