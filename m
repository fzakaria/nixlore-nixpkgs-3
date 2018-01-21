From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.oauthenticator & dependencies
Date: Sun, 21 Jan 2018 08:58:30 +0000
Message-ID: <34079.c359233588@nixpkgs.nixlore.dev>
In-Reply-To: <34079@nixpkgs.nixlore.dev>
References: <34079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34079#issuecomment-359233588
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good. Note that with `buildPython*` test dependencies are better specified using `checkInputs`. In that case they are only included when `doCheck = true`
