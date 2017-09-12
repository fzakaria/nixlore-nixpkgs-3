From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unexpected EOF reading a line
Date: Tue, 12 Sep 2017 04:45:09 +0000
Message-ID: <29257.c328734505@nixpkgs.nixlore.dev>
In-Reply-To: <29257@nixpkgs.nixlore.dev>
References: <29257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29257#issuecomment-328734505
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it was indeed nix, I found the magical command `nix-env --rollback` which got me back to a working state.
