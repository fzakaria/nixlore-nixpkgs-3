From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: 41.0.2 -> 42.0
Date: Thu, 05 Nov 2015 15:25:54 +0000
Message-ID: <10821.c154092871@nixpkgs.nixlore.dev>
In-Reply-To: <10821@nixpkgs.nixlore.dev>
References: <10821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10821#issuecomment-154092871
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian That `firefox` package is a source package, building a Firefox on local machine. This `firefox-bin` is a binary package, downloads and patchelf the binary distribution of Firefox built by Mozilla.
