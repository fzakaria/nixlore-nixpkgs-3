From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino: 1.6.9 -> 1.6.12 (second try)
Date: Mon, 10 Oct 2016 20:18:07 +0000
Message-ID: <19335.c252734713@nixpkgs.nixlore.dev>
In-Reply-To: <19335@nixpkgs.nixlore.dev>
References: <19335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19335#issuecomment-252734713
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann it allows network access while building. So it can download dependencies which are listed in `build/build.xml` but are not explicitly declared in `downloads.nix`, which shouldn't happen. (in my rudimentary understanding)
