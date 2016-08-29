From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newpkg: wspr 4.0
Date: Mon, 29 Aug 2016 16:08:51 +0000
Message-ID: <18077.c243170818@nixpkgs.nixlore.dev>
In-Reply-To: <18077@nixpkgs.nixlore.dev>
References: <18077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18077#issuecomment-243170818
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- PR title should be `<pkg>: init at <version>`
- you can remove the packages that are in `propagatedBuildInputs` from `buildInputs`
- `pkgconfig` could be `nativeBuildInput` instead of `buildInput`
- maybe you could use `buildPython*` instead of building the wrapper yourself in `installPhase`
