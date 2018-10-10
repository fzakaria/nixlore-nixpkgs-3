From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: update documentation
Date: Wed, 10 Oct 2018 01:51:48 +0000
Message-ID: <48132.c428410670@nixpkgs.nixlore.dev>
In-Reply-To: <48132@nixpkgs.nixlore.dev>
References: <48132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48132#issuecomment-428410670
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a suggestion (while you are at it :D) if you have time, it would be cool to expand on how to provide python bindings for programs like gpgme/notmuch/bcc. There was some standard here I think  https://github.com/NixOS/nixpkgs/pull/40470, like you should use { pythonSupport ? false/true } etc.

Also this is not specific to python but maybe having a rationale in nixpkgs doc as to the "why" we do things like this could be interesting (though it could also be another PR).
