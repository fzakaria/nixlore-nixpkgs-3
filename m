From: "jmackie" <jmackie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 07 Jan 2020 09:11:16 +0000
Message-ID: <76420.c571500534@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-571500534
X-GitHub-Login: jmackie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work @babariviere - so glad to see this finally coming to Nix!

I'm going to have a play around with it over the next few days, but one thing I've picked up already: `flutter create` relies on `unzip`, so you probably want to add that to the `targetPkgs` of the fhs env. 

In fact, it might be a good idea to make sure all the required tools (listed at the top of the install docs https://flutter.dev/docs/get-started/install/linux) are available :+1:
