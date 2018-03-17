From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: fix darwin build
Date: Sat, 17 Mar 2018 17:00:14 +0000
Message-ID: <37246.c373935787@nixpkgs.nixlore.dev>
In-Reply-To: <37246@nixpkgs.nixlore.dev>
References: <37246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37246#issuecomment-373935787
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer to stick with clang if it's just some straightforward warnings like this, but I definitively agree for more annoying cases like [cdo](https://hydra.nixos.org/build/70178128) https://github.com/NixOS/nixpkgs/commit/0c8e8ce7e879edbd66cc5728d470fbb246bc5d1e.
