From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: disable CMAKE_COMPILE_WARNING_AS_ERROR
Date: Wed, 30 Dec 2026 14:32:10 +0000
Message-ID: <348088.c8224128367@nixpkgs.nixlore.dev>
In-Reply-To: <348088@nixpkgs.nixlore.dev>
References: <348088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348088#issuecomment-8224128367
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Master already has `(lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)` since #591713, so this can be closed.
