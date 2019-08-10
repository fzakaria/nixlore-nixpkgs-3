From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: build with meson
Date: Sat, 10 Aug 2019 14:29:00 +0000
Message-ID: <57773.c520153258@nixpkgs.nixlore.dev>
In-Reply-To: <57773@nixpkgs.nixlore.dev>
References: <57773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57773#issuecomment-520153258
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build with musl:

https://github.com/NixOS/nixpkgs/issues/66441
