From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: propagatedNativeBuildInputs does not propagate
Date: Wed, 14 Jul 2021 11:38:12 +0000
Message-ID: <64992.c879818967@nixpkgs.nixlore.dev>
In-Reply-To: <64992@nixpkgs.nixlore.dev>
References: <64992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64992#issuecomment-879818967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe my proposal in https://github.com/NixOS/nixpkgs/issues/28327#issuecomment-879815573 helps here. Among other things I propose renaming `buildInputs` -> `components` and:

> I also expect `components` to help with the intuition around propagation and setup hooks, the thought being: component builds are like my own build, so their propagation and setup hooks behave like my own.
