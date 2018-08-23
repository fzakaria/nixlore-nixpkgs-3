From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam's "Steam Play" feature does not work on NixOS
Date: Thu, 23 Aug 2018 02:33:05 +0000
Message-ID: <45492.c415262420@nixpkgs.nixlore.dev>
In-Reply-To: <45492@nixpkgs.nixlore.dev>
References: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-415262420
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is to disable esync via `PROTON_NO_ESYNC=1`. You can set this per-game in Steam's launch options (`PROTON_NO_ESYNC=1 %command%`) or in Steam's environment.
