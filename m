From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tries to start/stop "-.mount" target
Date: Tue, 07 Apr 2020 17:16:17 +0000
Message-ID: <4002.c610513434@nixpkgs.nixlore.dev>
In-Reply-To: <4002@nixpkgs.nixlore.dev>
References: <4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4002#issuecomment-610513434
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got `stopping the following units: -.mount` when upgrading an AWS nixops deployment from 18.03 to 20.03.

Perhaps also relevant: https://github.com/NixOS/nixops/issues/353
