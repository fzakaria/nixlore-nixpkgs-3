From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install Calico on Kubernetes
Date: Wed, 12 Aug 2020 17:16:31 +0000
Message-ID: <53601.c673003365@nixpkgs.nixlore.dev>
In-Reply-To: <53601@nixpkgs.nixlore.dev>
References: <53601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53601#issuecomment-673003365
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still important, IMO. Having a not-completely-insane and well documented (for morons like me) way of initialising a cluster with Calico would go a long way to making the k8s derivations a lot more usable for more advanced scenarios, like IPv6 / IPv6DualStack.

(This comment brought to you by smashing my head against a cluster for about 4 weeks total at this point trying to get DualStack to work properly)
