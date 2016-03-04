From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zita-resampler: compilation not deterministic
Date: Fri, 04 Mar 2016 01:18:46 +0000
Message-ID: <13662.c192046341@nixpkgs.nixlore.dev>
In-Reply-To: <13662@nixpkgs.nixlore.dev>
References: <13662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13662#issuecomment-192046341
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that rebuilding zita-resampler and rebuilding then fixed guitarix.
Is the `CXXFLAGS += -march=native` Makefile line the "problem"?

Edit: fixed drumgizmo too
