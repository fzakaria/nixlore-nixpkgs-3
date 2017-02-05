From: "spy-tech" <spy-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use case for wine64 vs winewow?
Date: Sun, 05 Feb 2017 20:19:19 +0000
Message-ID: <21913.c277546023@nixpkgs.nixlore.dev>
In-Reply-To: <21913@nixpkgs.nixlore.dev>
References: <21913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21913#issuecomment-277546023
X-GitHub-Login: spy-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

64 bits wine is used by people who want to run Windows applications which require a lot of RAM. Games generally don't hit those levels. 

Options are good, but I am surprised you need to know that wine even exists as a Steam user on NixOS. 

Valve should just maintain a Nix expression :)
