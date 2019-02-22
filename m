From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using pandas-master
Date: Fri, 22 Feb 2019 08:23:51 +0000
Message-ID: <56183.c466314293@nixpkgs.nixlore.dev>
In-Reply-To: <56183@nixpkgs.nixlore.dev>
References: <56183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56183#issuecomment-466314293
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my program setup.py, I require `pandas >=0.24`, I removed the constraint and nix-shell works fine.
The real solution would be to be able to set pandas version but their setup.py looks complex and I don't think anything can be done in nix anyway ?
