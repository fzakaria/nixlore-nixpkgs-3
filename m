From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptop: init at 0.1.0
Date: Sun, 30 Jul 2017 20:58:40 +0000
Message-ID: <27778.c318929108@nixpkgs.nixlore.dev>
In-Reply-To: <27778@nixpkgs.nixlore.dev>
References: <27778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27778#issuecomment-318929108
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answer to the above question in case someone looks at it, courtesy of clever in IRC:
```
$ nix-shell -E 'with import <src>{}; stdenv.mkDerivation { name="dummy"; buildInputs = [ cryptop ]; }'
```
