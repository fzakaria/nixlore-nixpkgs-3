From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/desktop-managers/xterm: Disable by default"
Date: Tue, 01 Oct 2019 19:58:38 +0000
Message-ID: <70182.c537203458@nixpkgs.nixlore.dev>
In-Reply-To: <70182@nixpkgs.nixlore.dev>
References: <70182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70182#issuecomment-537203458
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like both issues were with lightdm? I think it is an upstream bug in that lightdm should give a better error message when there is no selected session. It's a classic "forgot about base case" (0) bug.
