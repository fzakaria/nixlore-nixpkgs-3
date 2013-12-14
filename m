From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding IntelliJ IDEA13 Community and Ultimate
Date: Sat, 14 Dec 2013 14:59:24 +0000
Message-ID: <1336.c30575434@nixpkgs.nixlore.dev>
In-Reply-To: <1336@nixpkgs.nixlore.dev>
References: <1336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1336#issuecomment-30575434
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For added purity I think also gnugrep and coreutils should be added to the wrapper. See ideas.sh script (the script that is wrapped). And add `patchShebangs "$out"` at the end of buildCommand to fixup #!/bin/sh shebangs.
