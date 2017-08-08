From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error in searx
Date: Tue, 08 Aug 2017 06:38:54 +0000
Message-ID: <28015.c320864616@nixpkgs.nixlore.dev>
In-Reply-To: <28015@nixpkgs.nixlore.dev>
References: <28015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28015#issuecomment-320864616
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c217f48c358db05bd0ad7893e8e3ebabe4784cbe is using `callPackages` instead of `callPackage`
