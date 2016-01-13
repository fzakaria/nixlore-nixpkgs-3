From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X server doesn't start since unstable channel update
Date: Wed, 13 Jan 2016 07:34:07 +0000
Message-ID: <12352.c171202239@nixpkgs.nixlore.dev>
In-Reply-To: <12352@nixpkgs.nixlore.dev>
References: <12352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12352#issuecomment-171202239
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after more investigation, this was a red herring. somehow display-manager.service file had some garbage in. nix-store --delete and rebuilding again fixed it
