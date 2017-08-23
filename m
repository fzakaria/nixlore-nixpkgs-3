From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Wed, 23 Aug 2017 00:04:14 +0000
Message-ID: <28376.c324184266@nixpkgs.nixlore.dev>
In-Reply-To: <28376@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#issuecomment-324184266
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't merge yet. I have one more change to make to fix an issue I just noticed with `nghttpx` in our own test (ocsp cert stapling needs python, so I need to wrap `nghttpx`).
