From: "pmyjavec" <pmyjavec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-mfa: init at v0.0.12
Date: Thu, 27 Feb 2020 10:39:32 +0000
Message-ID: <80686.c591901276@nixpkgs.nixlore.dev>
In-Reply-To: <80686@nixpkgs.nixlore.dev>
References: <80686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80686#issuecomment-591901276
X-GitHub-Login: pmyjavec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer done,

Question, do you know why after I applied the changes you requested the following command to install the package stopped working: 

`nix-env -f pkgs/top-level/all-packages.nix -i aws-mfa `

I have to use: 

`nix-env -f . -iA aws-mfa `

The first example would otherwise give me the error:

`error: cannot auto-call a function that has an argument without a default value ('lib')`

This is actually why I didn't do it the way you suggested in the first place.
`
