From: "bencahill" <bencahill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rmlint, a tool for removing duplicate files
Date: Mon, 10 Jun 2013 13:54:46 +0000
Message-ID: <605.c19199720@nixpkgs.nixlore.dev>
In-Reply-To: <605@nixpkgs.nixlore.dev>
References: <605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605#issuecomment-19199720
X-GitHub-Login: bencahill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Phreedom That's what I thought, so I tried it originally without that, and it didn't work. I think it's because rmlint's makefile doesn't use PREFIX, but rather DESTDIR.
