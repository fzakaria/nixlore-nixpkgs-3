From: "BerndAmend" <BerndAmend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 3.8.2 -> 3.9.1
Date: Wed, 06 Sep 2017 11:27:08 +0000
Message-ID: <28954.c327454801@nixpkgs.nixlore.dev>
In-Reply-To: <28954@nixpkgs.nixlore.dev>
References: <28954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28954#issuecomment-327454801
X-GitHub-Login: BerndAmend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment is a little bit misleading. cmakeWithGui in the all-packages.nix builds the qt5 version, cmakeWithQt4Gui builds the qt4 version. Previously the qt4 version was build by cmakeWithGui.
