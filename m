From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package for certificate-transparency
Date: Fri, 27 Nov 2015 11:17:48 +0000
Message-ID: <11122.c160117833@nixpkgs.nixlore.dev>
In-Reply-To: <11122@nixpkgs.nixlore.dev>
References: <11122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11122#issuecomment-160117833
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to do the following things:
- use a more recent certificate-transparency version which pulls in google/certificate-transparency#1062, which means I can remove a patch
- change libevent to compile TLS support by default
- rebase to latest master

I think this should be good to go now?
