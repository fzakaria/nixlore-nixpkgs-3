From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Sun, 06 Dec 2026 13:56:18 +0000
Message-ID: <596488.c7458570280@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7458570280
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206135618.YkI_grFXGxqxoTkWVh3LyKXhTAZxW3ATh627m6_oA9E@z>

The PR to build Wine with the Nixpkgs LLVM is https://github.com/NixOS/nixpkgs/pull/598316. I’ve made it uses LLVM 23, but once we’ve updated, I can change it to use the default LLVM.
