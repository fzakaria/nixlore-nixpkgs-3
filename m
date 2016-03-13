From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: remove legacy patches
Date: Sun, 13 Mar 2016 16:47:18 +0000
Message-ID: <13579.c195994082@nixpkgs.nixlore.dev>
In-Reply-To: <13579@nixpkgs.nixlore.dev>
References: <13579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13579#issuecomment-195994082
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Can we cherry-pick this into 16.03? Some darwin builds are breaking because of this (e.g. we have some Haskell packages breaking though I haven't investigated how they depend on pixman yet)
