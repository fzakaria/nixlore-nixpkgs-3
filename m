From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Questions / issues about cross-compiling
Date: Sun, 15 May 2016 10:34:24 +0000
Message-ID: <15461.c219277655@nixpkgs.nixlore.dev>
In-Reply-To: <15461@nixpkgs.nixlore.dev>
References: <15461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15461#issuecomment-219277655
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example would be packages that need to have their own native build in `nativeBuildInputs` when cross-compiling, because it uses some of its own binaries during the build, which it doesn't know how to build when cross-compiling.
