From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 25 Feb 2020 11:47:49 +0000
Message-ID: <76420.c590827942@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-590827942
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just updated from hotfix.5 to hotfix.8, seems to be broken now: :(

I was able to successfully build apps using hotfix.8 (using the flutter-testing branch of @babariviere). So maybe something else broke your environment (maybe facing https://github.com/flutter/flutter/issues/47972)? Did you try the usual stuff like:
```
flutter clean
flutter pub get
flutter pub cache repair
```
Otherwise I suggest moving this discussion somewhere else since it is reverted and not related to the PR anymore.
