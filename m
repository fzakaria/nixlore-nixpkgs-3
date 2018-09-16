From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to easily upgrade NixOS from <=17.09 to 18.09
Date: Sun, 16 Sep 2018 21:23:50 +0000
Message-ID: <46387.c421836018@nixpkgs.nixlore.dev>
In-Reply-To: <46387@nixpkgs.nixlore.dev>
References: <46387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46387#issuecomment-421836018
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could allow to just evaluate the nix package from nixpkgs and have a test that we do not use nix 2.0 features for its dependencies yet?
