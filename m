From: "johannesloetzsch" <johannesloetzsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 TeXstudio doesn't start
Date: Mon, 21 Oct 2019 13:17:42 +0000
Message-ID: <70511.c544510075@nixpkgs.nixlore.dev>
In-Reply-To: <70511@nixpkgs.nixlore.dev>
References: <70511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70511#issuecomment-544510075
X-GitHub-Login: johannesloetzsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem, installing `qt5Full` solved it. You may want try:

> nix-shell -p texstudio -p qt5Full --run texstudio
