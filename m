From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv.xml: wrapProgram buildInput requirement
Date: Sun, 13 Oct 2019 17:39:29 +0000
Message-ID: <71074.c541439561@nixpkgs.nixlore.dev>
In-Reply-To: <71074@nixpkgs.nixlore.dev>
References: <71074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71074#issuecomment-541439561
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's confusing because people might think `wrapProgram` is a separate thing when it all comes from `makeWrapper`. I might've made the mistake of trying to add `wrapProgram` to `nativeBuildInputs` way back, so it is confusing. We just need a comment explaining that `wrapProgram` is a convenience function also provided by the `makeWrapper` "package".
