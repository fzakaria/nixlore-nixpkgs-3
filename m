From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hruby by adding ruby_2_1 dependency
Date: Mon, 20 Apr 2015 20:12:05 +0000
Message-ID: <7442.c94556632@nixpkgs.nixlore.dev>
In-Reply-To: <7442@nixpkgs.nixlore.dev>
References: <7442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7442#issuecomment-94556632
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR, yes, the file was missing from the release tarball. This problem was fixed upstream in https://github.com/bartavelle/hruby/commit/22785b8bca9c6bd518c2d9dcc42898c9a8feeea4 (by adding an `extra-files:` stanza).
