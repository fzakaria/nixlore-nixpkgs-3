From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Mon, 14 Sep 2015 10:40:54 +0000
Message-ID: <9471.c140032912@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-140032912
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there _are_ other options, i.e. to make sure that our package set doesn't instantiate inconsistent configurations in the first place. Avoiding evalution errors is not the same thing as not printing them.
