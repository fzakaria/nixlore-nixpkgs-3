From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: use fetchFromCodeberg
Date: Wed, 16 Dec 2026 13:22:26 +0000
Message-ID: <603169.c7772165125@nixpkgs.nixlore.dev>
In-Reply-To: <603169@nixpkgs.nixlore.dev>
References: <603169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603169#issuecomment-7772165125
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the packages rely on `fetchgit` in any special way, checked for update scripts, uses of git in the derivations and built all of the packages.
