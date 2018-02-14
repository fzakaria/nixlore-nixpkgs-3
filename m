From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild needs access to current working directory
Date: Wed, 14 Feb 2018 21:59:46 +0000
Message-ID: <32007.c365758883@nixpkgs.nixlore.dev>
In-Reply-To: <32007@nixpkgs.nixlore.dev>
References: <32007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32007#issuecomment-365758883
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think at least `result` needs to be created. Therefore, access to the working directory makes sense.
