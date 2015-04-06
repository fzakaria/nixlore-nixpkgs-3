From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Migrate Agda infrastructure
Date: Mon, 06 Apr 2015 13:54:30 +0000
Message-ID: <7172.c90071568@nixpkgs.nixlore.dev>
In-Reply-To: <7172@nixpkgs.nixlore.dev>
References: <7172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7172#issuecomment-90071568
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not particularly happy about the fact that the fix for Agda is mixed up with a structural change of the default builder that -- when merged -- causes a complete re-build of every single Haskell package. Can we make those changes separately?
