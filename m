From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix bug. Replace networking.enableIntel2200BGFirmware
Date: Thu, 20 Jun 2019 21:29:09 +0000
Message-ID: <63091.c504207101@nixpkgs.nixlore.dev>
In-Reply-To: <63091@nixpkgs.nixlore.dev>
References: <63091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63091#issuecomment-504207101
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I am not sure either. I was told to do this PR on IRC.
What is sure though is the `nixos-generate-config` produced a config that didn't work and that manually changing the hardware-configuration to `hardware.enableRedistributableFirmware` fixed it.
