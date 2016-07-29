From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Naming of packages
Date: Fri, 29 Jul 2016 09:26:05 +0000
Message-ID: <11052.c236135460@nixpkgs.nixlore.dev>
In-Reply-To: <11052@nixpkgs.nixlore.dev>
References: <11052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11052#issuecomment-236135460
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We stick to upstream names when "upstream" is another distribution, like Hackage or PyPi, because people who want to install packages called "xYz" on Hackage will typically find it easiest to install "xYz" in Nix, too, rather than "xyz". In the firefox example Eelco used, however, upstream is just a single package provider and there is no systematic naming scheme or prior expectations from our users. In that case, the simplest choice -- "firefox" rather than "Firefox" -- works best.
