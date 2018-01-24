From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib fails to install
Date: Wed, 24 Jan 2018 13:19:46 +0000
Message-ID: <34223.c360130362@nixpkgs.nixlore.dev>
In-Reply-To: <34223@nixpkgs.nixlore.dev>
References: <34223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34223#issuecomment-360130362
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's always those namespace packages.... 

In this case this could be prevented by not adding certain backports packages to the closure that are not needed anyway. Fix is on staging (as of f4348cc5cbb).
