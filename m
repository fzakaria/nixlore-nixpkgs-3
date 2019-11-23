From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet complain about pinetry not installed when trying to open it
Date: Sat, 23 Nov 2019 14:33:02 +0000
Message-ID: <73332.c557802658@nixpkgs.nixlore.dev>
In-Reply-To: <73332@nixpkgs.nixlore.dev>
References: <73332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-557802658
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I just removed the `pinentry-program` line from `home.nix`, did `home-manager switch`, checked that that line was actually gone in `gpg-agent.conf`, rebooted (just to be sure) and it still works like a charm!
