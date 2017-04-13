From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 18:14:37 +0000
Message-ID: <24871.c293979602@nixpkgs.nixlore.dev>
In-Reply-To: <24871@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#issuecomment-293979602
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the coreutils change.

Stdenv does need some rework to fix the general issue of having its PATH clobbered by crossDrv buildInputs. I've already opened an issue for this, but didn't get any input. I've just now added some proposals for fixing the issue: https://github.com/NixOS/nixpkgs/issues/21191
