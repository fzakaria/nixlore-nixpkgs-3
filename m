From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 17:02:25 +0000
Message-ID: <567389.c7778947423@nixpkgs.nixlore.dev>
In-Reply-To: <567389@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#issuecomment-7778947423
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/42e5d332f2457f25bf8b2544dd1d9d1fcbd70fba/ci/OWNERS#L148-L150

Poke @ElvishJerricco, you're listed as a codeowner of this. Would like to have this stuff pulled out of that big `cat` command first before I make further changes for booting the installer on another architecture. If there's anything else I can do to check for possible regressions, please LMK.
