From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Thu, 24 May 2018 10:04:18 +0000
Message-ID: <40925.c391660257@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-391660257
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say it's fine to leave it broken, maybe we should add a comment in our .nix file, in case sb wonders :-)

Can you test and bump to `v0.2.93`? This contains a fix for a https://github.com/invoice-x/invoice2data/pull/134 I found out about yesterday, while trying to test it.
