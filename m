From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly fix nixos-version --hash when building from Git
Date: Tue, 09 Aug 2016 15:24:56 +0000
Message-ID: <17610.c238589205@nixpkgs.nixlore.dev>
In-Reply-To: <17610@nixpkgs.nixlore.dev>
References: <17610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17610#issuecomment-238589205
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs: Okay, this one is a lot more complicated, because it appends an `M` if the working dir is dirty (uses `git describe` for that). So leaving `.version-suffix` as-is for now.
