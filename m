From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: Don't set argv[0]
Date: Sat, 01 Oct 2016 18:27:24 +0000
Message-ID: <19140.c250928575@nixpkgs.nixlore.dev>
In-Reply-To: <19140@nixpkgs.nixlore.dev>
References: <19140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19140#issuecomment-250928575
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean when `mods != []` ? Are you handcrafting a mods.nix file? I ask because I've been delinquent in finishing the scripting to get from the manifest of mods returned by the mods api -> mod derivations. I have everything up to dependencies working, but I think I may just commit what I have, in case it's useful to anyone.
