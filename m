From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] python3.pkgs.joblib fails to build due to test failure
Date: Fri, 26 Apr 2019 08:56:11 +0000
Message-ID: <60248.c486982257@nixpkgs.nixlore.dev>
In-Reply-To: <60248@nixpkgs.nixlore.dev>
References: <60248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60248#issuecomment-486982257
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just using nix repl with the pkg set brought in by `import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/cf3e277dd0bd710af0df667e9364f4bd80c72713.tar.gz) {}`. And then `:b pkgs.python36Packages.joblib` or `:b pkgs.python37Packages.joblib`.
