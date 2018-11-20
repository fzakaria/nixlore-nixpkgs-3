From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kpcli: prompt shows ".kpcli-wrapped"
Date: Tue, 20 Nov 2018 17:23:06 +0000
Message-ID: <50845.c440357527@nixpkgs.nixlore.dev>
In-Reply-To: <50845@nixpkgs.nixlore.dev>
References: <50845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50845#issuecomment-440357527
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually this can be fixed with the --argv0 flag:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/kpcli/default.nix#L21-L24
