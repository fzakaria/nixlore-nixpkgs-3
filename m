From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.pkgs.numpy: update to 1.14.0
Date: Thu, 01 Mar 2018 16:09:40 +0000
Message-ID: <33559.c369641706@nixpkgs.nixlore.dev>
In-Reply-To: <33559@nixpkgs.nixlore.dev>
References: <33559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33559#issuecomment-369641706
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream datashape/blaze does not seem very active anymore so marking them as broken may make sense to do.  However, the tools do work just fine, so in this case I'm of the opinion we should simply disable the (specific) tests.
