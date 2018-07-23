From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix 1.7: build broken on master due to pyyaml bump
Date: Mon, 23 Jul 2018 12:09:42 +0000
Message-ID: <43999.c407036176@nixpkgs.nixlore.dev>
In-Reply-To: <43999@nixpkgs.nixlore.dev>
References: <43999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43999#issuecomment-407036176
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken by 3a0c4a8bf8282d1e9e959780de6fcca936ee9f44
cc @dotlambda we can patch the requirement here. Or, even better, vulnix removes the restriction.
