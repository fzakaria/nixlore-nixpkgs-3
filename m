From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage brings its own curl in PATH
Date: Thu, 26 Apr 2018 08:18:30 +0000
Message-ID: <38777.c384554545@nixpkgs.nixlore.dev>
In-Reply-To: <38777@nixpkgs.nixlore.dev>
References: <38777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38777#issuecomment-384554545
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just `rm $out/bin/curl` in `postInstall` and put it in as a dependency?
