From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.3 -> 1.21.0
Date: Wed, 04 Jul 2018 22:36:26 +0000
Message-ID: <42986.c402567808@nixpkgs.nixlore.dev>
In-Reply-To: <42986@nixpkgs.nixlore.dev>
References: <42986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42986#issuecomment-402567808
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version ships https://github.com/libuv/libuv/pull/1429 that moved libuv headers into a subdirectory, this breaks cmake build without https://gitlab.kitware.com/cmake/cmake/commit/889033b5c6847cf1f7bd789384405d59dc333bf6
