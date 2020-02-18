From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh completion/fpath not set in mosh/tmux
Date: Tue, 18 Feb 2020 13:28:36 +0000
Message-ID: <80437.c587459866@nixpkgs.nixlore.dev>
In-Reply-To: <80437@nixpkgs.nixlore.dev>
References: <80437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80437#issuecomment-587459866
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug was introduced by @ttuegel in 6a756af3e7a50c22a45f7d958657527ac47d2902
who changed this variable to `export`. What was the reasoning for not changing the environment of interactive non-login shells?
