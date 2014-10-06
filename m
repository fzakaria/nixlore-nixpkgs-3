From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New packages: claws-mail-3.10.1, libetpan-1.5.
Date: Mon, 06 Oct 2014 05:37:32 +0000
Message-ID: <4381.c57976383@nixpkgs.nixlore.dev>
In-Reply-To: <4381@nixpkgs.nixlore.dev>
References: <4381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4381#issuecomment-57976383
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khumba thanks, with packageOverrides works for me too. I think the syntax i mentioned above works if the config flags are set in all-packages.nix like the enableNetworkManager flag. I'm fine with packageOverrides.
