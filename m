From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replay Qt 5.12.3 version bump
Date: Sun, 10 Nov 2019 12:51:27 +0000
Message-ID: <66266.c552191894@nixpkgs.nixlore.dev>
In-Reply-To: <66266@nixpkgs.nixlore.dev>
References: <66266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66266#issuecomment-552191894
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied a patch and fixed `qt512.qtbase` in https://github.com/NixOS/nixpkgs/pull/72999.

We have to bump the Qt version on Darwin as Qt 5.11 does not build with latest mesa.
