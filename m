From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/systems:_don=E2=80=99t_clobber_"system"_in_?= =?utf-8?q?parsed_info?=
Date: Sat, 22 Feb 2020 20:42:48 +0000
Message-ID: <80820.r363049925@nixpkgs.nixlore.dev>
In-Reply-To: <80820@nixpkgs.nixlore.dev>
References: <80820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80820#pullrequestreview-363049925
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is overriding what the user wrote for `system`. I would rather make it an error to pass a `system` nix doesn't know about (e.g. one that doesn't have 2 components) or leave the behavior as-is before this PR.
