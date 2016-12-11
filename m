From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: added documentation to nixpkgs manual
Date: Sun, 11 Dec 2016 09:27:22 +0000
Message-ID: <21047.c266271883@nixpkgs.nixlore.dev>
In-Reply-To: <21047@nixpkgs.nixlore.dev>
References: <21047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21047#issuecomment-266271883
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for this documentation!

Several nitpicks (nothing major which prevents merging this):

1. What did you mean by "game cannot be started because it cannot be patched"? FHS environments don't patch the games, instead they try to emulate the surroundings;
2. Java can be enabled by `steam.override { withJava = true; }`; probably we want to just add it to the environment unconditionally, like Mono already...
