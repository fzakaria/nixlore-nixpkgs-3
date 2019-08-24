From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: init at 0.15.7
Date: Sat, 24 Aug 2019 13:13:30 +0000
Message-ID: <66758.c524549257@nixpkgs.nixlore.dev>
In-Reply-To: <66758@nixpkgs.nixlore.dev>
References: <66758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66758#issuecomment-524549257
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests always segfault in different tests, pretty sure that’s a race condition.

Building works flawlessly on NixOS, merging. We can disable the test suite conditionally should it also fail on hydra.
