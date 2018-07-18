From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Enable new dtags in a way that works with binutils 2.30.
Date: Wed, 18 Jul 2018 20:01:46 +0000
Message-ID: <43531.c406056155@nixpkgs.nixlore.dev>
In-Reply-To: <43531@nixpkgs.nixlore.dev>
References: <43531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43531#issuecomment-406056155
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked into this but

1) Wow! Awesome find and thanks for reporting! Really unfortunate that we missed this! I wonder how much this will explain/break? o___O.

2) Let's put together a simple test (maybe even installCheck?) that ensures this doesn't happen again.
