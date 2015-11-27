From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do we need a shebang in nix-prefetch-git?
Date: Fri, 27 Nov 2015 10:01:16 +0000
Message-ID: <11284.c160102728@nixpkgs.nixlore.dev>
In-Reply-To: <11284@nixpkgs.nixlore.dev>
References: <11284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11284#issuecomment-160102728
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shebang is necessary, IMHO, but we should have it refer to `/usr/bin/env bash` rather than `/bin/sh` if the script depends on `bash` rather than `sh`.
