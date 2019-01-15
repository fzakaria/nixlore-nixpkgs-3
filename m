From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make checkInputs native
Date: Tue, 15 Jan 2019 06:21:28 +0000
Message-ID: <53440.c454280070@nixpkgs.nixlore.dev>
In-Reply-To: <53440@nixpkgs.nixlore.dev>
References: <53440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53440#issuecomment-454280070
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't care either way, really, I used `buildInputs` because it seemed a sane choice at that moment, but I would expect nativeBuildInputs and buildInputs to do the same thing when build == host, hence the only question from me here is why does this even make a difference if we assume build == host situation to be the default for running tests, i.e.

> This signicantly improves the situation of Python packages when enabling strictDeps.

Why?
