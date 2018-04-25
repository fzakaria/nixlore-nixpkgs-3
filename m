From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: add CoreText support for darwin
Date: Wed, 25 Apr 2018 20:25:44 +0000
Message-ID: <39502.c384422547@nixpkgs.nixlore.dev>
In-Reply-To: <39502@nixpkgs.nixlore.dev>
References: <39502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39502#issuecomment-384422547
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about harfbuzz and harfbuzzFull, that's pretty common for packages with feature flags. It avoids extra dependencies by default while still making it available. (eg. nix-index will be able to find the `hb-coretext.h` header)
