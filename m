From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elm 0.19
Date: Fri, 24 Aug 2018 02:23:50 +0000
Message-ID: <45448.c415631359@nixpkgs.nixlore.dev>
In-Reply-To: <45448@nixpkgs.nixlore.dev>
References: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448#issuecomment-415631359
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that was the key!  https://github.com/jerith666/nixpkgs/commit/e7d0df84676d51fb0cbfbeb10dd32153489c3565 builds!

I haven't looked at `elm-format` or `elm-interface-to-json`, and the update instructions need to be updated.  I also don't have any 0.19-compatible elm code to really test it on, but `elm repl` at least works.  :)
