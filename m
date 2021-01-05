From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No in-build execution for CMake managed builds
Date: Tue, 05 Jan 2021 15:46:07 +0000
Message-ID: <22060.c754718010@nixpkgs.nixlore.dev>
In-Reply-To: <22060@nixpkgs.nixlore.dev>
References: <22060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22060#issuecomment-754718010
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 As this bit me again today while developing on a project, I'm wondering if you could help with fixing this issue. The previous attempt to fix this failed because of some issues [on darwin](https://github.com/NixOS/nixpkgs/commit/d5d4606190fc951b421e2bbd47585b99c46bf6bf), so you seem like the perfect person to turn to (being both maintainer of `cmake` and a (the?) top darwin contributor).
