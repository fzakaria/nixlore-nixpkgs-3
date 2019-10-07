From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: init at 12.0
Date: Mon, 07 Oct 2019 17:37:05 +0000
Message-ID: <70363.c539123009@nixpkgs.nixlore.dev>
In-Reply-To: <70363@nixpkgs.nixlore.dev>
References: <70363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70363#issuecomment-539123009
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, high rebuilds due to the `installPhase` change. Do we want this to hit staging? A good portion of the changes will be for the extensions (since each extension is effectively built 5x, one for each postgresql major version), so maybe it isn't really that bad...
