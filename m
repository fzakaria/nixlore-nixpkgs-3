From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Clang fails because clang-tblgen must be run.
Date: Fri, 18 May 2018 00:58:41 +0000
Message-ID: <40602.c390060855@nixpkgs.nixlore.dev>
In-Reply-To: <40602@nixpkgs.nixlore.dev>
References: <40602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40602#issuecomment-390060855
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't Clang's build system just build `clang-tblgen` using the native compiler regardless of whether it's being cross compiled or not?
