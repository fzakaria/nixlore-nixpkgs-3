From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Wed, 22 Feb 2017 18:35:40 +0000
Message-ID: <23074.c281759826@nixpkgs.nixlore.dev>
In-Reply-To: <23074@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#issuecomment-281759826
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not the maintainer nor do I have any formal connection to NixOS, but please verify manually that the built bazel can build C++ and Java binaries which, themselves, work properly.

Ideally someday there would be an automated test for this.
