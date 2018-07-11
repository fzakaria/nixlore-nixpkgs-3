From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell infra: Use splicing like normal `callPackage`
Date: Wed, 11 Jul 2018 11:00:27 +0000
Message-ID: <43264.c404130324@nixpkgs.nixlore.dev>
In-Reply-To: <43264@nixpkgs.nixlore.dev>
References: <43264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43264#issuecomment-404130324
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool!

So, does it mean that my concerns about `nativeGhc` being shifted by -3 instead of -2 become valid? :) (There is no real difference, of course, because in both cases all the platforms are the original build platform, bu conceptually.)
