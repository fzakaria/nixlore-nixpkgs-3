From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] acme service: letsencrypt cert auto-renewal with simp_le
Date: Sun, 13 Dec 2015 14:48:16 +0000
Message-ID: <11506.c164266248@nixpkgs.nixlore.dev>
In-Reply-To: <11506@nixpkgs.nixlore.dev>
References: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506#issuecomment-164266248
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if you look at the apache module and compare it to nginx, apache got all the love in the past. :) But we will probably hook in Apache and the other supported HTTP servers, too, if their respective modules already have support for vhosts.
