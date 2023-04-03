From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages should be able to easily depend on a pure software rendering version of libGL
Date: Mon, 03 Apr 2023 11:59:24 +0000
Message-ID: <62032.c1494189326@nixpkgs.nixlore.dev>
In-Reply-To: <62032@nixpkgs.nixlore.dev>
References: <62032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62032#issuecomment-1494189326
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be a good idea to have a standard way to get a software-only build of Mesa (you can already get it by overriding, but that's awkward), but packages depending on it is by default is something I'd be heavily against. "But it's more pure" is not a valid justification for delivering a bad user experience.
