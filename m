From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-webui 0.14.1
Date: Tue, 29 Dec 2026 10:56:46 +0000
Message-ID: <607338.c8183163778@nixpkgs.nixlore.dev>
In-Reply-To: <607338@nixpkgs.nixlore.dev>
References: <607338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607338#issuecomment-8183163778
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears open-webui is transiently broken due to broken *dependencies* on the *nixpkgs-unstable channel*, but it works on master (and release 26.11) git branches, so the next channel bump (that includes f8763bd75959e4f224476cf920ce6a10a22a38d2) should fix it.

I see https://github.com/NixOS/nixpkgs/pull/606374 is linked here, but that's not related to fixing the build.
