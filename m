From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL peer certificate or SSH remote key was not OK (60)
Date: Sun, 14 Nov 2021 22:15:32 +0000
Message-ID: <70939.c968373509@nixpkgs.nixlore.dev>
In-Reply-To: <70939@nixpkgs.nixlore.dev>
References: <70939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-968373509
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this issue when doing `nix-channel --update nixos-unstable`. Upgrading nix 2.2.2 to nix 2.3.10 solved it for me.
