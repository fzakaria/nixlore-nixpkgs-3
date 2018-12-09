From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Sun, 09 Dec 2018 21:44:08 +0000
Message-ID: <47608.c445574606@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-445574606
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems multiple people are affected - @danbst, what graphics card are you using? Maybe it's a driver problem…

What's your opinion on setting `LIBGL_ALWAYS_SOFTWARE` by default, like @yrashk did in https://github.com/yrashk/nix-home/commit/19bf8690b39e9d5747823dfbefee8d7e801205e1? It might be a performance hit, but better than the application not working for half of the users…

Also opened a support request at Zoom, and pointed them to this issue - maybe they have better ways to debug it, as they know how their software does opengl…
