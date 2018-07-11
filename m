From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-closure: needs build system mkdir and jq
Date: Wed, 11 Jul 2018 14:56:00 +0000
Message-ID: <42794.r136279751@nixpkgs.nixlore.dev>
In-Reply-To: <42794@nixpkgs.nixlore.dev>
References: <42794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42794#pullrequestreview-136279751
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think using nativeBuildInputs makes the most since here. PATH should not be set directly.
