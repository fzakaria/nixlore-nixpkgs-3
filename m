From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhall-nix install error: missing dependencies
Date: Tue, 17 Apr 2018 18:51:09 +0000
Message-ID: <37753.c382102093@nixpkgs.nixlore.dev>
In-Reply-To: <37753@nixpkgs.nixlore.dev>
References: <37753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37753#issuecomment-382102093
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable channel is finally updated, 21 days after the fix is merged.  Unfortunately, the package still doesn't build due to dhall itself:
``
Setup: Encountered missing dependencies:
dhall ==1.12.*
``
