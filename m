From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: Remove dynamiccompile tests for Darwin too
Date: Thu, 11 Jan 2018 21:41:13 +0000
Message-ID: <33723.c357070134@nixpkgs.nixlore.dev>
In-Reply-To: <33723@nixpkgs.nixlore.dev>
References: <33723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33723#issuecomment-357070134
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is a test that we – LDC – inherited from the upstream compiler frontend, where they assume AVX and AVX 2 to be available on build slaves.)
