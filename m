From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package darling
Date: Thu, 01 Aug 2019 12:47:01 +0000
Message-ID: <38628.c517271922@nixpkgs.nixlore.dev>
In-Reply-To: <38628@nixpkgs.nixlore.dev>
References: <38628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38628#issuecomment-517271922
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seem to be packaged by @matthewbauer, but only for macOS. If i understand the project correctly, that makes no sense. We want it on linux, to run macOS apps.

Also, the package has no version. That's probably because they havn't tagged a version yet. So this is pre-alpha state software.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/darling/default.nix

https://github.com/darlinghq/darling/issues/537

@matthewbauer could you update the package to the commit the "stable" AUR package uses and add a version as described here: https://github.com/NixOS/nixpkgs/blob/1ef7e40a9ce09c35103b4846a78b5dbb190e59c4/doc/coding-conventions.xml#L275 ?

https://aur.archlinux.org/packages/darling/

Then we can close this issue.
