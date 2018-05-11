From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtmanager: virt-install depends on file
Date: Fri, 11 May 2018 11:17:37 +0000
Message-ID: <40177.c388335615@nixpkgs.nixlore.dev>
In-Reply-To: <40177@nixpkgs.nixlore.dev>
References: <40177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40177#issuecomment-388335615
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have trouble reproducing this. Please provide

* a minimal specific example to reproduce the error
* The output of  `nix-shell -p nix-info --run "nix-info -m"`
* The output of `virt-install --version`
