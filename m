From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: wrap mplayer
Date: Fri, 21 Oct 2016 22:52:13 +0000
Message-ID: <18171.c255483777@nixpkgs.nixlore.dev>
In-Reply-To: <18171@nixpkgs.nixlore.dev>
References: <18171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18171#issuecomment-255483777
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the actual smplayer does not need to be exposed. it could be hidden in a `let in` statement.
A second derivation can set `mpv` by default to the path of of mplayer. There could be an option to allow a different backend to be selected.
