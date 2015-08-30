From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmit: add missing mesa dependency
Date: Sun, 30 Aug 2015 22:26:46 +0000
Message-ID: <9560.c136209642@nixpkgs.nixlore.dev>
In-Reply-To: <9560@nixpkgs.nixlore.dev>
References: <9560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9560#issuecomment-136209642
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qt5Full` is for user development environments; it was never suitable for package `buildInputs`. This package needs to be upgraded to use the Qt 5.4 split submodules; non-modular Qt is going away. I notice there's a `FIXME` in this expression about that. If you open an issue for this bug and ping the relevant maintainer, someone will take a look at it. :)
