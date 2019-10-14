From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to build expat
Date: Mon, 14 Oct 2019 08:16:34 +0000
Message-ID: <71075.c541546368@nixpkgs.nixlore.dev>
In-Reply-To: <71075@nixpkgs.nixlore.dev>
References: <71075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71075#issuecomment-541546368
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `-A` Nix searches based on the package name, which is ambigious. E.g., we have multiple `python3` packages.
