From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: couchdb: build fails with erlang issue
Date: Mon, 12 Mar 2018 12:52:04 +0000
Message-ID: <36823.c372298870@nixpkgs.nixlore.dev>
In-Reply-To: <36823@nixpkgs.nixlore.dev>
References: <36823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36823#issuecomment-372298870
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

erlang source has a lot of  `#!/bin/sh` shebangs. `patchShebangs` in `preConfigure` might help.
