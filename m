From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Salt: local minion (master on the same host) won't accept the RSA master PK
Date: Tue, 09 May 2017 22:49:02 +0000
Message-ID: <25434.c300323820@nixpkgs.nixlore.dev>
In-Reply-To: <25434@nixpkgs.nixlore.dev>
References: <25434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25434#issuecomment-300323820
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added a Salt master module for NixOS in #25632, and I am able to have NixOS Salt minions successfully connect to my NixOS Salt master. That PR also includes a Salt version bump. I don't know which of these fixed the problem, but this is now working for me; I'll try to add a Salt minion service shortly.
