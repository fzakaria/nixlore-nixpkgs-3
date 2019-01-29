From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use .tbd files for pure Darwin builds even against impure runtimes
Date: Tue, 29 Jan 2019 23:24:19 +0000
Message-ID: <19906.c458748115@nixpkgs.nixlore.dev>
In-Reply-To: <19906@nixpkgs.nixlore.dev>
References: <19906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19906#issuecomment-458748115
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a branch trying to get this in for iOS SDK support:

https://github.com/matthewbauer/nixpkgs/commit/69347697d3336d4b6add8276d9f75daf6f0cacf3

Unfortunately I get infinite recursion if I enableTapiSupport everywhere.
