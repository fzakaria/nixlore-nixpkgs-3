From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [wip] Various GNOME 3.26 libraries: update
Date: Fri, 01 Dec 2017 11:19:18 +0000
Message-ID: <30371.c348470181@nixpkgs.nixlore.dev>
In-Reply-To: <30371@nixpkgs.nixlore.dev>
References: <30371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30371#issuecomment-348470181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej ~~This does not seem to be the problem. The same tests fail even if I downgrade `fwup`. And it does not look like it depends on any other package changed in this PR.~~

Edit: I was fetching incorrect tarball, it indeed breaks with fwup ≥ 0.15. I opened an upstream issue https://github.com/fhunleth/fwup/issues/83
