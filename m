From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using Qt Creator: cannot find -lGL
Date: Mon, 17 Aug 2015 19:00:37 +0000
Message-ID: <9300.c131930619@nixpkgs.nixlore.dev>
In-Reply-To: <9300@nixpkgs.nixlore.dev>
References: <9300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9300#issuecomment-131930619
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this can be considered an upstream bug, because I think if qmake used `pkg-config --libs --cflags gl` it would all work just fine.
