From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pelican: pelican-quickstart created sites depend on installed bash version
Date: Thu, 05 Oct 2017 09:45:30 +0000
Message-ID: <30116.c334415217@nixpkgs.nixlore.dev>
In-Reply-To: <30116@nixpkgs.nixlore.dev>
References: <30116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30116#issuecomment-334415217
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are also some "/nix/store" references in ``./publishconf.py``. While we can easily change first line of ``develop-server.sh`` to ``#!/usr/bin/env bsh``. I have no idea how to fix ``publishconf.py`` yet
