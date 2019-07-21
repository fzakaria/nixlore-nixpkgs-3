From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.6.3 -> 1.7.0
Date: Sun, 21 Jul 2019 13:20:43 +0000
Message-ID: <65150.c513554116@nixpkgs.nixlore.dev>
In-Reply-To: <65150@nixpkgs.nixlore.dev>
References: <65150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65150#issuecomment-513554116
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added ``wrapQtAppsHook`` to ``nativeBuildInput``, ran ``nix-review wip -p qutebrowser`` in this branch and got the same error.
Am I doing it right?
