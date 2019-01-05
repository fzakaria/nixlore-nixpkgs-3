From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ovito is broken [no Qt]
Date: Sat, 05 Jan 2019 03:54:59 +0000
Message-ID: <53421.c451625201@nixpkgs.nixlore.dev>
In-Reply-To: <53421@nixpkgs.nixlore.dev>
References: <53421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53421#issuecomment-451625201
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

This one is a common problem (#24256). A workaround, that I usually use, is to do `nix-env -iA qt5.qtcore`.
