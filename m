From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsbeuter: add dev expression
Date: Thu, 14 Nov 2013 20:36:20 +0000
Message-ID: <1211.c28520391@nixpkgs.nixlore.dev>
In-Reply-To: <1211@nixpkgs.nixlore.dev>
References: <1211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1211#issuecomment-28520391
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you need the dev version? I see that we have packaged 2.6 and 2.7 was released in august. Why not just update to latest release?

+1 for the json stuff, but please wrap long lines (and use double single-quotes). I'm thinking of the longDescription attribute.

Hm, I see that the default.nix json-c expression has this long line too, but there is no need to let bad habits spread :-)
