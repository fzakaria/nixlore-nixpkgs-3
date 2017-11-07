From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP/RFC: stdenv: deprecate passing a string for configureFlags
Date: Tue, 07 Nov 2017 22:34:01 +0000
Message-ID: <15799.c342646441@nixpkgs.nixlore.dev>
In-Reply-To: <15799@nixpkgs.nixlore.dev>
References: <15799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15799#issuecomment-342646441
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible the number of non-list uses of `configureFlags` is pretty low? I'd be OK with just hard-removing support for that. Since I added `configurePlatforms` support, it's actually quite to make this an error as `configureFlags` gets appended anyways.
