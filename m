From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split boost into multiple packages
Date: Thu, 13 Jun 2024 15:12:18 +0000
Message-ID: <45462.c2165967075@nixpkgs.nixlore.dev>
In-Reply-To: <45462@nixpkgs.nixlore.dev>
References: <45462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45462#issuecomment-2165967075
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I was trying to clarify the constraints we have on the Nix semantics side of things.
Doesn't look that hard: https://stackoverflow.com/questions/4714289/boost-libraries-build-only-what-i-need
So it seems that the other open question is how to structure these new packages in Nixpkgs. Like how does it interact with the multiple boost versions that are supported? Where do the new attributes go, what's the naming scheme? New package sets?
I don't think we have particularly hard requirements on these things, so someone could just give it a go.
