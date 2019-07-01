From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Mon, 01 Jul 2019 21:13:43 +0000
Message-ID: <63553.c507428210@nixpkgs.nixlore.dev>
In-Reply-To: <63553@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#issuecomment-507428210
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have some concrete examples of where this would have been really useful? In general I think attrsets having an `.enable` option is nicer than this, but I understand that not all attrset options provide that, so this might be needed after all.

One thing I'd like to see for this is a test in `nixpkgs/lib/tests` though.
