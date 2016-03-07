From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: respect the `name` argument
Date: Mon, 07 Mar 2016 10:02:44 +0000
Message-ID: <10539.c193187901@nixpkgs.nixlore.dev>
In-Reply-To: <10539@nixpkgs.nixlore.dev>
References: <10539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10539#issuecomment-193187901
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh.

Well, then this is a question of unification. Right now, as far as I can tell, `name` is either given explicitly without an extension, or (in most cases) is derived from the URL, in which case it will have an extension. I’d say, the right thing to do is to add extensions to names all over nixpkgs (that’s 10 derivations, if my grep-fu is good enough).

@bjornfor ?
