From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ghcjsHEAD:_don=E2=80=99t_just_copy_&_replace,_r?= =?utf-8?q?euse_same_code?=
Date: Fri, 18 Nov 2016 00:41:18 +0000
Message-ID: <20493.c261415568@nixpkgs.nixlore.dev>
In-Reply-To: <20493@nixpkgs.nixlore.dev>
References: <20493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20493#issuecomment-261415568
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps the shims should be an argument as well?

They are! https://github.com/NixOS/nixpkgs/pull/20493/files#diff-f13bf85e6c9e824c1ccdfb265469c2c5R59

You can basically think of nix as a very powerful DSL, with better abstraction possibilities than most general purpose langs.
