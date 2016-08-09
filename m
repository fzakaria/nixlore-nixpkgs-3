From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs python repl isn't very terminal-friendly
Date: Tue, 09 Aug 2016 04:58:31 +0000
Message-ID: <17607.c238453821@nixpkgs.nixlore.dev>
In-Reply-To: <17607@nixpkgs.nixlore.dev>
References: <17607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17607#issuecomment-238453821
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Readline is available if you use `nix-shell -p pythonFull`.

Do you mean that the default `python` attribute should be changed, and/or documentation added?
