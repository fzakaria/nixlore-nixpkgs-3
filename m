From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] stdenv.mkDerivation: add support for env attrset
Date: Tue, 31 Dec 2019 18:24:10 +0000
Message-ID: <76732.c569970116@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732#issuecomment-569970116
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the validity of `env` at evaluation time seems potentially expensive. Maybe it can be checked at runtime (in the builder)?
