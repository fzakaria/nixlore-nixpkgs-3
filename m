From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling for mingw doesn't find gcc DLLs
Date: Mon, 05 Nov 2018 21:33:04 +0000
Message-ID: <38451.c436043205@nixpkgs.nixlore.dev>
In-Reply-To: <38451@nixpkgs.nixlore.dev>
References: <38451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38451#issuecomment-436043205
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For release-cross purposes, sure. But I don't want to give up on this irrevocably as DLLs are so idiomatic there. IIRC my script, once cc-wrapper behaves, makes it work pretty well as all the propagation is delayed to just exes, so we don't bloat library derivations.
