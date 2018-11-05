From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Prometheus: upgrade configuration module to use the 2.x package
Date: Mon, 05 Nov 2018 18:41:53 +0000
Message-ID: <46069.c435986937@nixpkgs.nixlore.dev>
In-Reply-To: <46069@nixpkgs.nixlore.dev>
References: <46069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46069#issuecomment-435986937
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@goblin sorry  for the noise, I'm currently rebasing it on master and I haven't finished yet.
About the user, it was my first take on the problem but I'm open to suggestions ;-) 
About the deletion of the old stuff: as other said, there's no upgrade path from Prometheus 1 to Prometheus 2, so the advised way to deal with it is to run them in parallel and configure the 1.x instance as source for the 2.x
