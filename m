From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PYTHONPATH is not set when using nix-shell and pythonFull
Date: Sat, 26 Apr 2014 10:35:01 +0000
Message-ID: <2411.c41465444@nixpkgs.nixlore.dev>
In-Reply-To: <2411@nixpkgs.nixlore.dev>
References: <2411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2411#issuecomment-41465444
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why should $PYTHONPATH be set? The generated wrapper doesn't require it.
