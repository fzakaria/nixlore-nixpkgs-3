From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc-crossref can't be built, since it requires pandoc < 2.5, and nixpkgs pandoc is 2.5
Date: Fri, 14 Aug 2020 13:38:50 +0000
Message-ID: <53998.c674079513@nixpkgs.nixlore.dev>
In-Reply-To: <53998@nixpkgs.nixlore.dev>
References: <53998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53998#issuecomment-674079513
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I am not sure how `nix run` works however, the package is still marked as broken on the current master and adding `-f channel:nixos-unstable` to your command makes it fail.

Is this the expected behaviour?
