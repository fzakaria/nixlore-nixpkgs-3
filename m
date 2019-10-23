From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.0 -> 1.1
Date: Wed, 23 Oct 2019 10:21:32 +0000
Message-ID: <71612.c545375621@nixpkgs.nixlore.dev>
In-Reply-To: <71612@nixpkgs.nixlore.dev>
References: <71612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71612#issuecomment-545375621
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danjuv bazel tests were already broken on darwin before that - see https://github.com/NixOS/nixpkgs/issues/70994.

Fixing these tests on darwin should probably be done in a followup PR.
