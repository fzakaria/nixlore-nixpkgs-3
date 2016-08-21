From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add 1.7 compiler
Date: Sun, 21 Aug 2016 18:59:42 +0000
Message-ID: <17805.c241275038@nixpkgs.nixlore.dev>
In-Reply-To: <17805@nixpkgs.nixlore.dev>
References: <17805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17805#issuecomment-241275038
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set it as default `go`, and  replace fetchurl with fetchFromGitHub.

But also I see it fail on osx, can someone on osx look on it? (I haven't any osx around)
