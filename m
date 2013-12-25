From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding IntelliJ IDEA13 Community and Ultimate
Date: Wed, 25 Dec 2013 19:16:51 +0000
Message-ID: <1336.c31203971@nixpkgs.nixlore.dev>
In-Reply-To: <1336@nixpkgs.nixlore.dev>
References: <1336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1336#issuecomment-31203971
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, `builtins.getAttr stdenv.system sources` would evaluate stdenv.system and pick e.g. "x86_64-linux" attribute from the sources attrset. It would not pick "stdenv.system" attribute directly from "sources" as I thought just a minute ago.
