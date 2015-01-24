From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: add missing libs and clean up
Date: Sat, 24 Jan 2015 13:16:27 +0000
Message-ID: <5907.c71316081@nixpkgs.nixlore.dev>
In-Reply-To: <5907@nixpkgs.nixlore.dev>
References: <5907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5907#issuecomment-71316081
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct, for me this builds only using the setting `enableParallelBuilding = false`. I suggest you change to false in the build expression so that we don't waste compiles.
