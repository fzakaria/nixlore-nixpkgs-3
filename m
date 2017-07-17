From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.5.3 -> 2.6.1
Date: Mon, 17 Jul 2017 18:15:40 +0000
Message-ID: <24577.c315836994@nixpkgs.nixlore.dev>
In-Reply-To: <24577@nixpkgs.nixlore.dev>
References: <24577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24577#issuecomment-315836994
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking in nixpkgs, I find little indication that qtsvg is "special". All packages I see simply add it to buildInputs and that's that.

Ok, found one package that does some tricks with Qt deps:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/robotics/qgroundcontrol/default.nix#L53-L65

(But it treats all Qt deps equal, no special handling for qtsvg.)
