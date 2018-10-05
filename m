From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Fri, 05 Oct 2018 14:36:39 +0000
Message-ID: <40706.c427387739@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-427387739
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A friend of mine tried to package another QT application ([his nixpkgs brandch to add beam-mw](https://github.com/keks/nixpkgs/tree/addpkg/beam-mw)) and stumbled over this.

I got interested in nodeeditor and made [this branch](https://github.com/cryptix/nixpkgs/tree/add/nodeeditor), using a copy of `sqlitebrowser`s approach (which is also qt). It works but just installs the examples.
