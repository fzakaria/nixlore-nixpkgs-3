From: "CrazedProgrammer" <CrazedProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ath10k driver fails at startup
Date: Tue, 26 Feb 2019 20:49:44 +0000
Message-ID: <56355.c467607771@nixpkgs.nixlore.dev>
In-Reply-To: <56355@nixpkgs.nixlore.dev>
References: <56355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56355#issuecomment-467607771
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have the option [`hardware.enableRedistributableFirmware`](https://nixos.org/nixos/options.html#hardware.enableredistributablefirmware) enabled? I had the same kind of issue with my Intel WiFi chip when it wasn't enabled.
