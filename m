From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: init at 0.0.8
Date: Mon, 23 Jul 2018 20:38:09 +0000
Message-ID: <43212.c407193129@nixpkgs.nixlore.dev>
In-Reply-To: <43212@nixpkgs.nixlore.dev>
References: <43212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43212#issuecomment-407193129
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's provided here: https://github.com/NixOS/nixpkgs/blob/55bc53d1dd9f99e59a8f218e98b5e484e2e6eae8/nixos/modules/config/timezone.nix

and indeed I have `time.timeZone = "Europe/London";` in my `configuration.nix`. I think this needs to be fixed upstream, but happy to accept PR with patch that stops ocaml logging from failing over if `/etc/localtime` doesn't exist.
