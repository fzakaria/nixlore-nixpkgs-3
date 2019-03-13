From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Wed, 13 Mar 2019 15:35:29 +0000
Message-ID: <56922.c472475513@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-472475513
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, perhaps [this approach](https://www.knot-dns.cz/docs/2.8/singlehtml/index.html#example-3)?  For a master server, that is.  For slaves the preceding example would probably be suitable, but we haven't really discussed slaves here yet.
