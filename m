From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: undo `local -n` change
Date: Tue, 25 Jul 2017 13:11:40 +0000
Message-ID: <27618.c317732500@nixpkgs.nixlore.dev>
In-Reply-To: <27618@nixpkgs.nixlore.dev>
References: <27618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27618#issuecomment-317732500
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started working on that. But staging was completely broken on Darwin (couldn't even build stdenv, so not my changes).
