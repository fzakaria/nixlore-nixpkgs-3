From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_jre8=5Fheadless:_'minimal'_attribute_is_added_t?= =?utf-8?q?o_'openjdk-darwin/8.nix'=E2=80=A6?=
Date: Sat, 08 Oct 2016 09:30:54 +0000
Message-ID: <19348.c252414355@nixpkgs.nixlore.dev>
In-Reply-To: <19348@nixpkgs.nixlore.dev>
References: <19348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19348#issuecomment-252414355
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I fixed it the other way instead to avoid adding a nop flag to `openjdk-darwin` -- see https://github.com/NixOS/nixpkgs/commit/f561eb158e8ee434258d091a2ecd00e13235e4e1. Thank you very much for the heads up!
