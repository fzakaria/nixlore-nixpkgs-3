From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fix Darwin build
Date: Tue, 31 Mar 2015 20:52:20 +0000
Message-ID: <7112.c88240450@nixpkgs.nixlore.dev>
In-Reply-To: <7112@nixpkgs.nixlore.dev>
References: <7112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7112#issuecomment-88240450
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt that means you probably need to either add `libintlOrNull` to the build-inputs, or explicitly add `-lintl` to `NIX_LDFLAGS`.
