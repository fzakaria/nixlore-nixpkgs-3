From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: idiomatic nix filetype plugin
Date: Sat, 21 Apr 2018 21:46:11 +0000
Message-ID: <39260.c383333735@nixpkgs.nixlore.dev>
In-Reply-To: <39260@nixpkgs.nixlore.dev>
References: <39260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39260#issuecomment-383333735
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 do you mean ftplugin/nix.vim, or the entire vim/ft-support-nix.patch?

Long term, I am in favor of removing the patch and submitting the files upstream (it is not difficult). However, I am also in favor of making these improvements right now, addressing additional issues that you see, and submitting upstream once things have settled.
