From: "Snehi-Khade" <Snehi-Khade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i python2 python3 failed due to bin/2to3
Date: Tue, 14 Apr 2015 15:04:08 +0000
Message-ID: <4860.c92893917@nixpkgs.nixlore.dev>
In-Reply-To: <4860@nixpkgs.nixlore.dev>
References: <4860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4860#issuecomment-92893917
X-GitHub-Login: Snehi-Khade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Type :
nix-env --set-flag priority 1 python

nix-env --set-flag priority 2 python3
and both python(default) and python3 will install
