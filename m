From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy-gmusic: failed with exit code 25
Date: Thu, 25 Jul 2019 12:18:26 +0000
Message-ID: <63861.c515020784@nixpkgs.nixlore.dev>
In-Reply-To: <63861@nixpkgs.nixlore.dev>
References: <63861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63861#issuecomment-515020784
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, but for what it's worth 
```
nix-shell --pure -p mopidy mopidy-mopify mopidy-gmusic --run mopidy
```
works.

Edit: I of course meant to use `mopidy-gmusic` instead of `mopidy-spotify`
