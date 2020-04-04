From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Sat, 04 Apr 2020 14:50:46 +0000
Message-ID: <72074.c609040000@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-609040000
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But maybe there's another strategy here I am missing.

How about having a the new structured stdenv as `stdenv2`, while packages get migrated? And finally rename stdenv2 to stdenv? If this is doing everything in-place I'm afraid of breakage.
