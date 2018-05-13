From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel ist stuck, hydra eval fails (too many heap sections)
Date: Sun, 13 May 2018 21:14:36 +0000
Message-ID: <40456.c388656494@nixpkgs.nixlore.dev>
In-Reply-To: <40456@nixpkgs.nixlore.dev>
References: <40456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40456#issuecomment-388656494
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually are we sure that he stateversion is harmless? There are tons of them- one per eval. Not sure if that could break something but it’s possible. Maybe someone can try reverting that change.
