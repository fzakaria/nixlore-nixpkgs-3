From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PYTHONPATH is not set when using nix-shell and pythonFull
Date: Sat, 26 Apr 2014 12:21:36 +0000
Message-ID: <2411.c41467320@nixpkgs.nixlore.dev>
In-Reply-To: <2411@nixpkgs.nixlore.dev>
References: <2411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2411#issuecomment-41467320
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now I see what you mean. Python-full finds its wrapped modules, but it doesn't find additional ones from buildInputs. I'll look into it.
