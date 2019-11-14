From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passff-host: incorrect location for Firefox native messaging host manifest
Date: Thu, 14 Nov 2019 16:00:42 +0000
Message-ID: <73090.c553953522@nixpkgs.nixlore.dev>
In-Reply-To: <73090@nixpkgs.nixlore.dev>
References: <73090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73090#issuecomment-553953522
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this path may indeed be correct but firefox isn't loading the messaging host if this package is installed system-wide. I was only able to get it to work by installing it via `nix-env`.
