From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peek fails when rendering GIF
Date: Wed, 27 Mar 2019 11:48:07 +0000
Message-ID: <58433.c477114457@nixpkgs.nixlore.dev>
In-Reply-To: <58433@nixpkgs.nixlore.dev>
References: <58433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58433#issuecomment-477114457
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved this by installing `gnome3.dconf` and enabling `programs.dconf.enable = true;`.
