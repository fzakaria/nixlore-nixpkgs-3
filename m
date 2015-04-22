From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Wed, 22 Apr 2015 08:26:22 +0000
Message-ID: <7446.c95072473@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-95072473
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Phreedom somewhat I agree that packages should have a degree of freedom on what flags should be enabled or not, it's a little hard to decide though. A tri-state might be a solution.

Yeah whatever, bringing config in the scope works too, it was just to say we can do this directly at callPackage level without further magic.

The meta for flags might be acceptable, not sure. Given all the examples we have of flags usage, I believe a meta description of flags wouldn't hurt.

About fixing the naming ecc., that's the last problem, really. It will be done, step by step, as packages break, ecc.. I don't even think about it.
