From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] An importable modulesPath, once again
Date: Sun, 07 Jun 2015 12:21:00 +0000
Message-ID: <8204.c109746981@nixpkgs.nixlore.dev>
In-Reply-To: <8204@nixpkgs.nixlore.dev>
References: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-109746981
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: avoids the "special treatment of NixOS in the module system" problem and doesn't do scope magic. Bikeshedding possible on the name of `specialArgs` but I don't really care personally.
