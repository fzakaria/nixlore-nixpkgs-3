From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add subdirectories of site-lisp/ to Emacs' load-path
Date: Sun, 10 Mar 2019 19:39:15 +0000
Message-ID: <33412.c471336941@nixpkgs.nixlore.dev>
In-Reply-To: <33412@nixpkgs.nixlore.dev>
References: <33412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33412#issuecomment-471336941
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the package `realgud` which have subdirectories that include "non-public" files, which gets required as the wrong package for `python`, `js` etc. See https://github.com/realgud/realgud/issues/234#issuecomment-471254002

Perhaps this should be revisited? I am not sure if this potentially breaks some other packages.
