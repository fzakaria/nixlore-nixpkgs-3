From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Sat, 06 Sep 2014 19:04:31 +0000
Message-ID: <1000.c54724800@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-54724800
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a darwin only issue? I don't see it on NixOS. When installing aspell I get `~/.nix-profile/lib/aspell` (which the code in /etc/profile picks up), not `~/.nix-profile/lib/aspell-0.60`.
