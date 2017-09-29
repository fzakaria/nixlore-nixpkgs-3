From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: enable plugins by default
Date: Fri, 29 Sep 2017 11:53:25 +0000
Message-ID: <29145.c333106514@nixpkgs.nixlore.dev>
In-Reply-To: <29145@nixpkgs.nixlore.dev>
References: <29145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29145#issuecomment-333106514
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, but if you always use uwsgi with one additional plugin, I'd approve its top-level derivation so that it can be installed from the binary cache.
