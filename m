From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuapl: 1.6 -> 1.7
Date: Mon, 20 Mar 2017 09:55:21 +0000
Message-ID: <24114.r27803336@nixpkgs.nixlore.dev>
In-Reply-To: <24114@nixpkgs.nixlore.dev>
References: <24114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24114#pullrequestreview-27803336
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Remove with stdenv.lib; from meta and move to top then you can then remove stdenv.libbfrom optionals and optionalString
