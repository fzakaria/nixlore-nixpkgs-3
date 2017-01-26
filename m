From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.legitfs: init at 0.3
Date: Thu, 26 Jan 2017 10:04:48 +0000
Message-ID: <22137.c275350987@nixpkgs.nixlore.dev>
In-Reply-To: <22137@nixpkgs.nixlore.dev>
References: <22137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22137#issuecomment-275350987
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I just noticed that version 0.4 was released at the same time as this PR.

This updated version
* Has myself as a maintainer.
* Uses version 0.4.0
* Updates fastimport for py3k support (as legitfs added support for py3k in the meantime).
* Still runs no tests, because legitfs has none
