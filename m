From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable parallel building
Date: Mon, 24 Sep 2018 20:48:49 +0000
Message-ID: <46406.c424119685@nixpkgs.nixlore.dev>
In-Reply-To: <46406@nixpkgs.nixlore.dev>
References: <46406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46406#issuecomment-424119685
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're not sure about this we could put it in its own little Hydra jobset and restart the build multiple times to see what happens.
