From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enrich PATH of networkmanager dispatcher
Date: Wed, 25 Apr 2018 07:14:16 +0000
Message-ID: <39468.c384184031@nixpkgs.nixlore.dev>
In-Reply-To: <39468@nixpkgs.nixlore.dev>
References: <39468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39468#issuecomment-384184031
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you intend to share these "hooks"? Do you intend to install them system-wide? Or should users be able to install them themselves?

In case of the former, you would have to use Nix on NixOS. Then you have the possibility to make the substitution, or to extend `$PATH`. In case of the latter, extending `$PATH` would be the only solution.
