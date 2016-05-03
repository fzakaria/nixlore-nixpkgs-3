From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Additional travis checks
Date: Tue, 03 May 2016 23:59:14 +0000
Message-ID: <15118.c216702602@nixpkgs.nixlore.dev>
In-Reply-To: <15118@nixpkgs.nixlore.dev>
References: <15118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15118#issuecomment-216702602
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so the manuals can be a real problem with a cold hydra cache, because you then need to build a bunch of Haskell stuff.
