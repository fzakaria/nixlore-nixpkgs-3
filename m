From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: determine whether libGL.so.1 is present
Date: Fri, 14 Oct 2016 06:30:23 +0000
Message-ID: <19518.c253720364@nixpkgs.nixlore.dev>
In-Reply-To: <19518@nixpkgs.nixlore.dev>
References: <19518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19518#issuecomment-253720364
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it can be a Nix assert, since we won't be able to check for `hardware.driSupport32Bit` on non-NixOS systems. So we would have to add a check during the build but at the beginning. @abbradar would know
