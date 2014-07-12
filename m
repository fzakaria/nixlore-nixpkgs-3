From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Gnome Boxes (access remote or virtual systems)
Date: Sat, 12 Jul 2014 12:52:32 +0000
Message-ID: <3253.c48810577@nixpkgs.nixlore.dev>
In-Reply-To: <3253@nixpkgs.nixlore.dev>
References: <3253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3253#issuecomment-48810577
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: Ah, thanks for catching that. Changed to use `for prog in "$out/bin/"*` (seems more future proof to me) and renamed to `gnome-boxes`.
