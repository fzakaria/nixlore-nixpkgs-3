From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer fails to start
Date: Tue, 26 Dec 2017 15:05:24 +0000
Message-ID: <32666.c353977940@nixpkgs.nixlore.dev>
In-Reply-To: <32666@nixpkgs.nixlore.dev>
References: <32666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32666#issuecomment-353977940
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I belive the cherry-picked commit is this: 992dee07c6b71b5fd7bbe83d6c1ebc0ca65277de (plus some revert + re-revert after, but nevermind that). system-config-printer works for me on release-17.09 branch.
