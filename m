From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document conventions around environment.systemPackages
Date: Sun, 24 Jan 2016 08:24:53 +0000
Message-ID: <12575.c174266790@nixpkgs.nixlore.dev>
In-Reply-To: <12575@nixpkgs.nixlore.dev>
References: <12575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12575#issuecomment-174266790
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose many services should add their packages to `system.extraDependencies` instead of `environment.systemPackages`?
