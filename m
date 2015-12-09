From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSChrootEnv requires root, possibly unnecessarily
Date: Wed, 09 Dec 2015 17:37:20 +0000
Message-ID: <11559.c163334738@nixpkgs.nixlore.dev>
In-Reply-To: <11559@nixpkgs.nixlore.dev>
References: <11559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11559#issuecomment-163334738
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See buildFHSUserEnv and https://nixos.org/wiki/FHS_environments.

Steam uses buildFHSUserEnv, nothing uses buildFHSChrootEnv; maybe we should just remove buildFHSChrootEnv?
