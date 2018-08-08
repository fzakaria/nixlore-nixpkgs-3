From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.11.1 -> 0.13
Date: Wed, 08 Aug 2018 07:14:59 +0000
Message-ID: <44226.c411310186@nixpkgs.nixlore.dev>
In-Reply-To: <44226@nixpkgs.nixlore.dev>
References: <44226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44226#issuecomment-411310186
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this PR to make `vim` optional at a build time (enabled by default).

Also, the issue with composition feature is only happening in certain configurations, and is not Nixpkgs-specific. It's been acknowledged and is being worked on https://github.com/astroidmail/astroid/issues/532. It only affects some users.
