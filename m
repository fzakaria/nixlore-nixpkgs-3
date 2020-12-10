From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform and terragrunt fail to build on darwin
Date: Thu, 10 Dec 2020 21:31:52 +0000
Message-ID: <58297.c742812788@nixpkgs.nixlore.dev>
In-Reply-To: <58297@nixpkgs.nixlore.dev>
References: <58297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58297#issuecomment-742812788
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/106572 . You'll have to install terraform side-by-side with terragrunt now.
