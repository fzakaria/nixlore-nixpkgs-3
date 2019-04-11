From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update (ldc: 1.14.0 -> 1.15.0, dmd: 2.084.1 -> 2.085.1, dtools: 2.084.1 -> 2.085.1, dub: 1.13.0 -> 1.14.0)
Date: Thu, 11 Apr 2019 02:20:12 +0000
Message-ID: <59197.r225301698@nixpkgs.nixlore.dev>
In-Reply-To: <59197@nixpkgs.nixlore.dev>
References: <59197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59197#pullrequestreview-225301698
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
This passes nix-review on NixOS. The darwin build is broken until a fix for #57120 lands.
I also had a success when building the original version of this PR on Linux (non-NixOS) using nix-review (on top of d5cc30b721ea10bd01db69f465e505effba245ad).

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
