From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Mon, 07 Dec 2026 14:52:01 +0000
Message-ID: <598316.c7485843072@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#issuecomment-7485843072
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207145201.cshjsk6YaihndOCyV8ye0MVQBAOKxJ_0g8sfw9WDnMY@z>

@reckenrode Sounds like a plan. May be even in this case worth to compile linux side of wine with llvm as well. (although I see no benefits on it, and some doubts, like wine developers rely on some gcc behaviour in cross-part)
