From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.werkzeug: 0.14.1 -> 0.15.1
Date: Mon, 01 Apr 2019 14:35:09 +0000
Message-ID: <58179.c478605134@nixpkgs.nixlore.dev>
In-Reply-To: <58179@nixpkgs.nixlore.dev>
References: <58179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58179#issuecomment-478605134
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks octoprint:
```
ImportError: cannot import name cached_property
```
cc @abbradar @peterhoeg
