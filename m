From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: init at 1.1.0-beta.5
Date: Wed, 03 Jan 2018 23:12:00 +0000
Message-ID: <32619.c355154321@nixpkgs.nixlore.dev>
In-Reply-To: <32619@nixpkgs.nixlore.dev>
References: <32619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32619#issuecomment-355154321
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley I'm not sure if you receive the hydra build failure emails but I received one for a recent build on `master`: https://hydra.nixos.org/build/66165023

It looks like they do not retain released beta artifacts (i.e. the deb file can't be fetched by Nix now).
