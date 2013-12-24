From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aegisub: New Package
Date: Tue, 24 Dec 2013 10:30:36 +0000
Message-ID: <1400.c31166760@nixpkgs.nixlore.dev>
In-Reply-To: <1400@nixpkgs.nixlore.dev>
References: <1400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1400#issuecomment-31166760
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. About your TODOs:

```
# TODO: parametrize lua version
# TODO: parametrize wxGTK version
```

That is generally handled by not taking a version specific input such as "lua5_1" as function parameter, but instead take "lua" and then pass "lua = lua5_1" (or whatever) to the function when called from all-packages.nix.
