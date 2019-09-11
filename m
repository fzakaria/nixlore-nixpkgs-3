From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: fix build with openssl 1.1
Date: Wed, 11 Sep 2019 02:56:15 +0000
Message-ID: <67906.c530198290@nixpkgs.nixlore.dev>
In-Reply-To: <67906@nixpkgs.nixlore.dev>
References: <67906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67906#issuecomment-530198290
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin i can do that, yes. that would require using autoreconfHook which we don't currently use as this derivation uses a release tarball as src
