From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-apple-macros: 1.4.1 -> 1.5.0
Date: Mon, 28 Dec 2026 14:37:44 +0000
Message-ID: <606792.c8153764260@nixpkgs.nixlore.dev>
In-Reply-To: <606792@nixpkgs.nixlore.dev>
References: <606792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606792#issuecomment-8153764260
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kabiroberai, we already provide FoundationMacros in the toolchain built with `FOUNDATION_FRAMEWORK`. I assume the issue addressed by https://github.com/xtool-org/OpenAppleMacros/commit/4c5d7cad3c01f50629ac06141a112bcdaf17a77e is using xtool to cross-compile from Linux where the toolchain macros are not built this way?
