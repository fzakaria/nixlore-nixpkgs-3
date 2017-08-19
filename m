From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine seems not to build in parallel
Date: Sat, 19 Aug 2017 18:16:42 +0000
Message-ID: <28405.c323539286@nixpkgs.nixlore.dev>
In-Reply-To: <28405@nixpkgs.nixlore.dev>
References: <28405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28405#issuecomment-323539286
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooooh yes of course, I forgot that -j is for number of builds running in parallel and that `--cores` (shorter than `--option build-cores` :p ) is for parallelism within builds… Never mind me…
