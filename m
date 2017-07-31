From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsec fix kernel version
Date: Mon, 31 Jul 2017 12:38:30 +0000
Message-ID: <25743.c319055098@nixpkgs.nixlore.dev>
In-Reply-To: <25743@nixpkgs.nixlore.dev>
References: <25743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25743#issuecomment-319055098
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how much it helps @mrobbetts but we do have the Copperhead kernel in nixpkgs (https://github.com/copperhead/linux-hardened). They integrate and update regularly and a lot of changes are based on PaX/grsec (Repo says "Changes from PaX / grsecurity are marked as such")
