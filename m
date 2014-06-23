From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnsmasq: Update 2.69 -> 2.71
Date: Mon, 23 Jun 2014 21:17:07 +0000
Message-ID: <3058.c46903307@nixpkgs.nixlore.dev>
In-Reply-To: <3058@nixpkgs.nixlore.dev>
References: <3058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3058#issuecomment-46903307
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington: It is possible to configure by only providing dependency or setting them null by default in all-packages.nix. See octave for example. Are you intentionally using additional flags?
