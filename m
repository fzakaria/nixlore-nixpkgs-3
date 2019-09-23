From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: Simplify custom build process
Date: Mon, 23 Sep 2019 03:08:32 +0000
Message-ID: <69219.c533947713@nixpkgs.nixlore.dev>
In-Reply-To: <69219@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219#issuecomment-533947713
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With suggestions from @hlolli in #68820, I can try merging the build deps into nodePackages. This would have the disadvantage of having to keep a `package.json` up to date with whatever Iosevka decides to do but would also mean no several-thousand line generated node file :P I personally wouldn't mind having the package.json be part of the update process, but what does everyone else think?
