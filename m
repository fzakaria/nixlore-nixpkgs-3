From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.luks: remove x86_64/i586 AES modules
Date: Tue, 05 May 2020 12:08:12 +0000
Message-ID: <85074.c624016536@nixpkgs.nixlore.dev>
In-Reply-To: <85074@nixpkgs.nixlore.dev>
References: <85074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85074#issuecomment-624016536
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace @Emantor Is there anything else I can do to help this along?

You could test this on your main machine, alternatively post a minimal configuration to reproduce your bug, than I can test this fix. Testing on your machine can be done with:
`nixos-rebuild switch -I nixpkgs=/path/to/this/pr/checked/out` and a reboot, if it doesn't work just choose an older generation. Make sure you don't have automatic garbage collection enabled.

I don't currently have the time to come up with a reproducing configuration myself, unfortunately :disappointed:
