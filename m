From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Tue, 20 Feb 2018 11:28:06 +0000
Message-ID: <35151.c366948793@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#issuecomment-366948793
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar this seems to be more complicated on Darwin. Let's reverse the last commit and set `platforms=linux` in virtmanager as well. If anyone needs this on Darwin, they can figure it out.
