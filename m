From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 17.02 -> 17.07
Date: Sat, 30 Dec 2017 00:49:55 +0000
Message-ID: <33193.c354518011@nixpkgs.nixlore.dev>
In-Reply-To: <33193@nixpkgs.nixlore.dev>
References: <33193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33193#issuecomment-354518011
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is reasonable, given that it's just a version bump, but patching Makefile to refer to `c++` rather than `g++` would make it build on Darwin.
