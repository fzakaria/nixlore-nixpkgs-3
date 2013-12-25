From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding IntelliJ IDEA13 Community and Ultimate
Date: Wed, 25 Dec 2013 19:31:36 +0000
Message-ID: <1336.c31204160@nixpkgs.nixlore.dev>
In-Reply-To: <1336@nixpkgs.nixlore.dev>
References: <1336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1336#issuecomment-31204160
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo: I'm sorry, but I don't see what you just said has anything to do with what I'm asking.

What I'm asking is whether it makes any sense to have `src ? builtins.getAttr stdenv.system sources, sources ? null,` instead of just `src,`, given that there is no reasonable default for the "src" attribute and "sources" looks unused.
