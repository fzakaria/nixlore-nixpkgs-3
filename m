From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shotwell: Segmentation fault on current master
Date: Sat, 20 Jun 2020 18:25:08 +0000
Message-ID: <70435.c647030004@nixpkgs.nixlore.dev>
In-Reply-To: <70435@nixpkgs.nixlore.dev>
References: <70435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70435#issuecomment-647030004
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shotwell runs for me on master and release-20.03. But not with `nix-shell --pure ...` though, since then it cannot open the display (missing env vars).
