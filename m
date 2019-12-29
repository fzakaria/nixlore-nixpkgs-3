From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsStatic: set BUILD_SHARED_LIBS=OFF for cmake
Date: Sun, 29 Dec 2019 21:05:55 +0000
Message-ID: <76659.r336975101@nixpkgs.nixlore.dev>
In-Reply-To: <76659@nixpkgs.nixlore.dev>
References: <76659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76659#pullrequestreview-336975101
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this make any existing pkg overrides obsolete? If so, you should remove those from the explicit set in `static.nix`.
