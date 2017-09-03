From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim module: allow to set global vimrc
Date: Sun, 03 Sep 2017 13:40:23 +0000
Message-ID: <28925.c326805661@nixpkgs.nixlore.dev>
In-Reply-To: <28925@nixpkgs.nixlore.dev>
References: <28925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28925#issuecomment-326805661
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see the need for this option because it's such a thin wrapper around ```environment.etc."vimrc" = ..."```. But if others like it, then OK.
