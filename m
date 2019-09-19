From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.0.0 -> 2.1.0
Date: Thu, 19 Sep 2019 18:56:35 +0000
Message-ID: <68248.c533263674@nixpkgs.nixlore.dev>
In-Reply-To: <68248@nixpkgs.nixlore.dev>
References: <68248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68248#issuecomment-533263674
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to handle `cereal`. I'm currently not comfortable to maintain it myself and it is only used for prusa-slicer in NixOS.

Would inlining it in the `prusa-slicer` derivation be better than having a separate package without a maintainer?
