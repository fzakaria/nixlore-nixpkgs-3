From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skypeforlinux: gnome2 cleanup
Date: Mon, 28 May 2018 16:03:38 +0000
Message-ID: <41176.c392561956@nixpkgs.nixlore.dev>
In-Reply-To: <41176@nixpkgs.nixlore.dev>
References: <41176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41176#issuecomment-392561956
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we will want to get rid of GConf from `gnome3` package set as well. It should not even be there, we should probably move it to a new package set called `abandonware`, if not remove it completely.
