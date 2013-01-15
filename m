From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPython suffix vs prefix
Date: Tue, 15 Jan 2013 20:31:48 +0000
Message-ID: <264.c12287560@nixpkgs.nixlore.dev>
In-Reply-To: <264@nixpkgs.nixlore.dev>
References: <264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264#issuecomment-12287560
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that makes program behaviour less predictable, since it might pick up the "wrong" version of a dependency from the calling user's $PYTHONPATH.
