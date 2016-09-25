From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorganize gnome package set
Date: Sun, 25 Sep 2016 22:27:14 +0000
Message-ID: <18952.c249450660@nixpkgs.nixlore.dev>
In-Reply-To: <18952@nixpkgs.nixlore.dev>
References: <18952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18952#issuecomment-249450660
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**gtk+**: the duplication could be avoided e.g. by having most of the expression shared and then just stubs [like this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/protobuf/2.6.nix) in individual gnome releases.
