From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly fix nixos-version --hash when building from Git
Date: Tue, 09 Aug 2016 15:19:12 +0000
Message-ID: <17610.c238587316@nixpkgs.nixlore.dev>
In-Reply-To: <17610@nixpkgs.nixlore.dev>
References: <17610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17610#issuecomment-238587316
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, I'm on board with that. I thought that you removed the support for `.git-revision` entirely, but you just don't create it when `nixos-rebuild`ing, but still support it for channels. That makes sense! But in that case, I think you can remove the code for `.version-suffix` as well?
