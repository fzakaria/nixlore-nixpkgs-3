From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.borgbackup fails
Date: Tue, 10 Nov 2020 08:59:07 +0000
Message-ID: <64471.c724562177@nixpkgs.nixlore.dev>
In-Reply-To: <64471@nixpkgs.nixlore.dev>
References: <64471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64471#issuecomment-724562177
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 You should open a PR with that patch (changes conditional on `stdenv.targetPlatform.isStatic`)!
