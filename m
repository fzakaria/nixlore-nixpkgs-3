From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iana-etc: 2.30 -> 20170317
Date: Tue, 21 Mar 2017 00:12:09 +0000
Message-ID: <24053.c287937481@nixpkgs.nixlore.dev>
In-Reply-To: <24053@nixpkgs.nixlore.dev>
References: <24053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24053#issuecomment-287937481
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra No the original proposition of #23621 is to fetch content directly from IANA website and not rely on a third-party to provide a system file.
It has been re-updated just now in that sense. Also now it will always fetch the most up-to-date content from IANA, which means it would continuously make reliable `etc` files without the need to regularly update a hash in the Nix definition of `iana-etc`
