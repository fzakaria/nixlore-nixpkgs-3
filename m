From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't create folder, " __nix_qt5__/bin": File exists
Date: Thu, 21 Sep 2017 08:23:10 +0000
Message-ID: <29589.c331087430@nixpkgs.nixlore.dev>
In-Reply-To: <29589@nixpkgs.nixlore.dev>
References: <29589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29589#issuecomment-331087430
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried running a preUnpack hook to remove the folder but the error appears before the hook is run :'(
