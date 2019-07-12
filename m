From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: 67.0.4 -> 68.0 [Critical security fixes]
Date: Fri, 12 Jul 2019 18:03:42 +0000
Message-ID: <64577.r261399881@nixpkgs.nixlore.dev>
In-Reply-To: <64577@nixpkgs.nixlore.dev>
References: <64577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64577#pullrequestreview-261399881
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran the update script and confirmed the results.

`nix-review`:
```
https://github.com/NixOS/nixpkgs/pull/64577
4 package were build:
dropbox dropbox-cli firefox-bin-unwrapped mate.caja-dropbox
```

Tested firefox binaries for en-GB and en-US.
Closure size is slightly down.

LGTM

Reviewed-by: gloaming <gloaming@users.noreply.github.com>
