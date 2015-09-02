From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 02 Sep 2015 16:29:36 +0000
Message-ID: <287.c137157924@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-137157924
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, fixing `biber` would be low-priority because one can install and use it separately -- having it in `PATH` should suffice. Maybe making `pkgFilter` a list of outputs instead of a function would suffice? This should be simple and look better.
EDIT: by "outputs" I meant "run", "doc" etc
