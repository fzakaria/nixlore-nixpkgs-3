From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Generate a JWT secret for git LFS
Date: Mon, 17 Jun 2019 11:21:57 +0000
Message-ID: <63101.c502642426@nixpkgs.nixlore.dev>
In-Reply-To: <63101@nixpkgs.nixlore.dev>
References: <63101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63101#issuecomment-502642426
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ it looks like we should use [this](https://github.com/go-gitea/gitea/pull/3531) instead. Bonus points awarded if you modify the existing secrets to use this method as well.
