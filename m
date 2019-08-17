From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sat, 17 Aug 2019 21:31:18 +0000
Message-ID: <66796.c522272002@nixpkgs.nixlore.dev>
In-Reply-To: <66796@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#issuecomment-522272002
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we sort these plz? :)

Well, AFAICS the usual etiquette is to keep maintainers in the order of their appearance. Not that I insist doing it this way, but I feel like this would be a question deserving an RFC. :)

> Unrelated, but what's the advantage of passing `lib` as an input to the derivation?

Because `lib`, semantically speaking, is not really a part of `stdenv`. It is also shorter. So, since `lib` was already in the arguments it seemed prudent to change this.
