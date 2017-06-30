From: "larver-imvu" <larver-imvu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't figure out how to install pip programs
Date: Fri, 30 Jun 2017 21:46:10 +0000
Message-ID: <26933.c312379816@nixpkgs.nixlore.dev>
In-Reply-To: <26933@nixpkgs.nixlore.dev>
References: <26933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26933#issuecomment-312379816
X-GitHub-Login: larver-imvu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@omrisim210  If you are willing to use nix-shell as described in 9.11.3.7, then yes it works for programs as well as libraries. I personally put `pylint` in my `requirements.txt` to invoke the `pylint` command line program.
