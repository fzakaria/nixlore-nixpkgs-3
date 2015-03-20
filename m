From: "nmikhailov" <nmikhailov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Fri, 20 Mar 2015 13:41:39 +0000
Message-ID: <6768.c84019388@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-84019388
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I agree about policy management. About different underlying systems: I thought that it will be left to package maintainer, eg. on systems where capabilities are not available suid will be set instead.
