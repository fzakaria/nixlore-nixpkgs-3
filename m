From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] notmuch: set emacs off by default
Date: Tue, 07 Apr 2020 15:54:32 +0000
Message-ID: <84610.c610469484@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610#issuecomment-610469484
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, this will not pull in emacs two times when I configure `environment.systemPackages = [ pkgs.nemoutt pkgs.notmuch ];`

No, but it will pull two different version of notmuch - the 1st `notmuch` is essentially `notmuch-lib` which has a size of 560Kb while the other `notmuch` will have a size of 1.4M.
