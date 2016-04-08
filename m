From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lombok: init at 1.16.8
Date: Fri, 08 Apr 2016 16:33:33 +0000
Message-ID: <14518.c207505071@nixpkgs.nixlore.dev>
In-Reply-To: <14518@nixpkgs.nixlore.dev>
References: <14518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14518#issuecomment-207505071
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried building the package from source, but it looks like the derivation is impure (I get different hashes each time I build).
Is this a normal thing with java libraries and can I do something about this?
