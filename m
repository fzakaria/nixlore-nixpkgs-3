From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpodder: Update to 3.8.0
Date: Thu, 07 Aug 2014 17:37:10 +0000
Message-ID: <3486.c51505154@nixpkgs.nixlore.dev>
In-Reply-To: <3486@nixpkgs.nixlore.dev>
References: <3486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3486#issuecomment-51505154
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
#!/nix/store/rr4vmi7zzbximnrfj7czya1wy4k0ii9d-python-2.7.8/bin/python2.7
# -*- coding: utf-8 -*-

#
# gPodder - A media aggregator and podcast client
# Copyright (c) 2005-2014 Thomas Perl and the gPodder Team
#
[snip]

import sys; sys.argv[0] = '.gpodder-wrapped'
"""
gPodder enables you to subscribe to media feeds (RSS, Atom, YouTube,
Soundcloud, Vimeo and XSPF) and automatically download new content.

This is the gPodder GUI. See gpo(1) for the command-line interface.
"""

import sys
import os
import os.path
import platform
import logging
[snip]
```
