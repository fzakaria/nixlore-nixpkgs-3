From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Wed, 27 Sep 2017 14:58:09 +0000
Message-ID: <29392.c332549718@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-332549718
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rpath is pretty weird – what does $ORIGIN and XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX mean?

$ORIGIN gets replaced with the directory containing the program or shared object being run (at runtime). It's a feature of ld, see http://man7.org/linux/man-pages/man8/ld.so.8.html. Idk about the X's.
