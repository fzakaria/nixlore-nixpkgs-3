From: "MilesBreslin" <MilesBreslin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: Fix configuration file
Date: Fri, 10 Apr 2020 02:08:16 +0000
Message-ID: <80878.c611840999@nixpkgs.nixlore.dev>
In-Reply-To: <80878@nixpkgs.nixlore.dev>
References: <80878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80878#issuecomment-611840999
X-GitHub-Login: MilesBreslin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse You're missing the `builtins.readFile` above. The package requires a string then it converts that to a file, then copies it to it's place.

Reguardless, that shows my commit is working :)
