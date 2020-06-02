From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellFor with callCabal2nix puts all the package's src into the store instead of just package.yaml
Date: Tue, 02 Jun 2020 06:40:25 +0000
Message-ID: <86775.c637311805@nixpkgs.nixlore.dev>
In-Reply-To: <86775@nixpkgs.nixlore.dev>
References: <86775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86775#issuecomment-637311805
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps something simple like an additional argument to callCabal2nix to turn off this behavior would be a good stopgap
