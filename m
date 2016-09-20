From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Spock-api-ghcjs_doesn=E2=80=99t_find_ghcjs-base?=
Date: Tue, 20 Sep 2016 14:14:33 +0000
Message-ID: <18789.c248313735@nixpkgs.nixlore.dev>
In-Reply-To: <18789@nixpkgs.nixlore.dev>
References: <18789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18789#issuecomment-248313735
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, if you build non-ghcjs the package is missing and it throws a “called without required argument `ghcjs-base`“ error . So this needs a redesign. What speaks against modeling the backends after how nixpkgs itself deals with architectures? Some derivations work for everything, some only for a subset.
