From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: init at 1.10.45
Date: Sun, 08 Jul 2018 09:04:26 +0000
Message-ID: <43142.c403273614@nixpkgs.nixlore.dev>
In-Reply-To: <43142@nixpkgs.nixlore.dev>
References: <43142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43142#issuecomment-403273614
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i split into `unpackPhase` and `installPhase`, i also called `preInstall` and `postInstall` hooks from `installPhase`. For `fixupPhase` i had to disable striping. Also added me as maintainer.
