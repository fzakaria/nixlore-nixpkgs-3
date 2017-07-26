From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 17:57:33 +0000
Message-ID: <27657.c318133235@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318133235
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `for dir/lib*.so` is what "relying on nullglob" implies ... I suppose you can always restore its previous state afterwards, to be maximally conservative.
