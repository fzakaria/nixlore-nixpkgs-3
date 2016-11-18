From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugseverywhere: Fix to contain libbe
Date: Fri, 18 Nov 2016 11:30:08 +0000
Message-ID: <20517.c261510902@nixpkgs.nixlore.dev>
In-Reply-To: <20517@nixpkgs.nixlore.dev>
References: <20517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20517#issuecomment-261510902
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's because you override the installPhase. If more steps need to be done during installation, the postInstall hook should be used.
