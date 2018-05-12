From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: warn on missing `stateVersion`
Date: Sat, 12 May 2018 19:16:32 +0000
Message-ID: <39447.c388576805@nixpkgs.nixlore.dev>
In-Reply-To: <39447@nixpkgs.nixlore.dev>
References: <39447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39447#issuecomment-388576805
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, building `.vm` attribute should work exactly as before as it uses normal `configuration.nix`. VM tests might generate some warnings, but that could be cleaned up later.

Let's just check, I guess

@GrahamcOfBorg test boot
