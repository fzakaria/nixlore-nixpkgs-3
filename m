From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.2.7 -> 2.4.0
Date: Wed, 02 Aug 2017 15:55:57 +0000
Message-ID: <27832.c319716229@nixpkgs.nixlore.dev>
In-Reply-To: <27832@nixpkgs.nixlore.dev>
References: <27832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27832#issuecomment-319716229
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the fact that I did not break the thing with the package update, I did not worry to much about that (this is why I dropped the WIP tag). Also, someone using wireshark will probably want to install it with `programs.wireshark.enable = true;` to be able to use it without root privileges.

However, if I refer to https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/qt.xml#L52 I understand that I should be able to run it with `nix-shell`, which I cannot, as stated in my previous comment. Is that also expected?
