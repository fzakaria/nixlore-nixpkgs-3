From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "value is null while a string was expected" during `nixos-rebuild`
Date: Sat, 16 Sep 2017 19:15:26 +0000
Message-ID: <29466.c329989077@nixpkgs.nixlore.dev>
In-Reply-To: <29466@nixpkgs.nixlore.dev>
References: <29466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29466#issuecomment-329989077
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, if I add `createMailUser = false'` to my `configuration.nix`, it evaluates again.
