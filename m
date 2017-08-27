From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Binutils-wrapper: Init by refactoring out of cc-wrapper
Date: Sun, 27 Aug 2017 22:28:57 +0000
Message-ID: <28557.c325228999@nixpkgs.nixlore.dev>
In-Reply-To: <28557@nixpkgs.nixlore.dev>
References: <28557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28557#issuecomment-325228999
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something really weird is going on where binutils' configure tests for various headers fail despite the underlying `gcc -E conftest.c` succeeding.
