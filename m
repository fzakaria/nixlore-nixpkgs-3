From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "ar: command not found" in cross-compiling glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf
Date: Wed, 27 Dec 2017 13:45:02 +0000
Message-ID: <33023.c354116026@nixpkgs.nixlore.dev>
In-Reply-To: <33023@nixpkgs.nixlore.dev>
References: <33023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33023#issuecomment-354116026
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry I should have also pointed out https://github.com/NixOS/nixpkgs/pull/30882 which contains all the per-package fixes. (The first PR's misc changes are mainly to keep the *native* builds from regressin.)

The plan is to land the first PR more or less as is to get the foundation on place, and then land the per-package fixes much more rapidly.
