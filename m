From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sun, 15 Jan 2017 15:43:24 +0000
Message-ID: <21268.c272703090@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-272703090
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy The main point of smart slicing *alone* is so people not thinking about cross cause less damage. You're argument is good in that yes, if one bothers to purposely use a package in an unconventional way, they probably can also be bothered to specify the others explicitly.

The best argument I can think of for opt-out splicing per-package is clearly signalling to future maintainers which packages are used in non-standard ways without them being lost in the noise of everything being manual.
