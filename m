From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: define defaut state dir (/var...) prefix
Date: Tue, 18 Feb 2014 16:25:24 +0000
Message-ID: <1773.c35401911@nixpkgs.nixlore.dev>
In-Reply-To: <1773@nixpkgs.nixlore.dev>
References: <1773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1773#issuecomment-35401911
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, they won't work with changed state dir if they won't get rebuilt,
but that's something that has to be fixed upstream.
On Feb 18, 2014 5:21 PM, "Vladimír Čunát" notifications@github.com wrote:

> Note: many packages need to know the state dir at configure-time (so
> rebuild is typically needed).
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1773#issuecomment-35401388
> .
