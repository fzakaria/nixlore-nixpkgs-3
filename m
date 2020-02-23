From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Sun, 23 Feb 2020 12:46:25 +0000
Message-ID: <80871.c590065207@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-590065207
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only most recent change to rngd service https://github.com/NixOS/nixpkgs/pull/79833.
Perhaps try reverting it and see if there's a difference (in a controllable environment)
