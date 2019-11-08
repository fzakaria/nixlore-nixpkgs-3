From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not allowed to have a loginless system
Date: Fri, 08 Nov 2019 15:06:21 +0000
Message-ID: <73003.c551863235@nixpkgs.nixlore.dev>
In-Reply-To: <73003@nixpkgs.nixlore.dev>
References: <73003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73003#issuecomment-551863235
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about not enabling ssh and disabling the getty?
It should completely lock anyone out, unless I am missing something. Take a look at the `nixos/modules/profiles/headless.nix` profile.
