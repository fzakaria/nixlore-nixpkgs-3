From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to build expat
Date: Mon, 14 Oct 2019 06:56:49 +0000
Message-ID: <71075.c541523763@nixpkgs.nixlore.dev>
In-Reply-To: <71075@nixpkgs.nixlore.dev>
References: <71075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71075#issuecomment-541523763
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't use `nix-env -i python3`. Instead, use an attribute path, `nix-env -iA python3`. Notice the `A`.

Other than that, this is a valid issue.
