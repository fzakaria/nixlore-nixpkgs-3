From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to resolve recursive library/test dependencies in Haskell?
Date: Tue, 01 May 2018 02:02:40 +0000
Message-ID: <34110.c385581186@nixpkgs.nixlore.dev>
In-Reply-To: <34110@nixpkgs.nixlore.dev>
References: <34110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34110#issuecomment-385581186
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I’m not sure how this can help, as `test-util` doesn’t have any tests anyway. It consist only of a library and it is its library that depends on `lib`.
