From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: tiny cleanups
Date: Fri, 20 May 2016 04:36:46 +0000
Message-ID: <15560.c220515367@nixpkgs.nixlore.dev>
In-Reply-To: <15560@nixpkgs.nixlore.dev>
References: <15560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15560#issuecomment-220515367
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use NetworkManager, so perhaps this is obvious, but what happens if I set `dns = "unbound"` without doing anything else? What does NetworkManager assume about the environment in that case?
