From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build rustc{Beta,Unstable} on Hydra?
Date: Thu, 24 Nov 2016 17:26:05 +0000
Message-ID: <18111.c262821853@nixpkgs.nixlore.dev>
In-Reply-To: <18111@nixpkgs.nixlore.dev>
References: <18111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18111#issuecomment-262821853
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it boils down if we should treat `nixpkgs.git` as a stable API. This surely isn't the right ticket to discuss this.

Also keep in mind that you can always pin your nixpkgs to a specific revision or a `stable` channel. Those are guaranteed to have a stable api.
