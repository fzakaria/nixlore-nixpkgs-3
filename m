From: "ahstro" <ahstro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-oracle: init at 1.1.1
Date: Tue, 31 Oct 2017 16:10:07 +0000
Message-ID: <31036.c340813596@nixpkgs.nixlore.dev>
In-Reply-To: <31036@nixpkgs.nixlore.dev>
References: <31036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31036#issuecomment-340813596
X-GitHub-Login: ahstro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis Hmm, that's unfortunate, I don't really know how to go about doing that, at least not in a clean way. What was the wall you struck with your PR?

Also, what is the purpose of the `elmPackages` namespace? From what I understand, `nodePackages` and `haskellPackages` are from `npm` and `hackage` respectively, where as `elmPackages` seem to specify the domain and not the source? I'm way to new to Nix/NixOS to know what the convention is.
