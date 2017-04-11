From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cartopy cannot find geos library
Date: Tue, 11 Apr 2017 21:26:11 +0000
Message-ID: <24805.c293404989@nixpkgs.nixlore.dev>
In-Reply-To: <24805@nixpkgs.nixlore.dev>
References: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-293404989
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it wasn't closed by accident. You describe an issue with a package that is not part of Nixpkgs tree. Furthermore, I cannot reproduce your issue. I tried again, with nixos-17.03 @ 69d9061908162bd973fcf34d0fc6dc9d9f8cf9ed and again I could not reproduce your issue. 

I took the trace and made some fixes, but now another module is needed but missing (`shapefile`). I'm closing this again until you provide a minimal working example.
