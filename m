From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/amd-npu: init
Date: Mon, 14 Dec 2026 13:47:24 +0000
Message-ID: <578489.c7701046713@nixpkgs.nixlore.dev>
In-Reply-To: <578489@nixpkgs.nixlore.dev>
References: <578489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578489#issuecomment-7701046713
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any news @shikanime ?
> 
> Still waiting on @513841

Okay thx ^^. I'm currently use https://github.com/noamsto/nix-amd-ai for now. 

Maybe an stupid question about the [module nix-amd-ai udev definition](https://github.com/noamsto/nix-amd-ai/blob/14265117e2dac833a001059637c0b3c8112bba0a/modules/amd-npu.nix#L1306)

The render groups definition is useless ? I see you not implement it and udev don't define render on npu driver on nix-amd-ai. 

Just to confirm i understand well ^^.
