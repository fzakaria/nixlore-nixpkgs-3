From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firmwareLinuxNonfree 2019-07-17 breaks iwlwifi
Date: Tue, 13 Aug 2019 17:49:34 +0000
Message-ID: <66575.c520937446@nixpkgs.nixlore.dev>
In-Reply-To: <66575@nixpkgs.nixlore.dev>
References: <66575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66575#issuecomment-520937446
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't had any errors on my XPS (if it even uses any of the firmware) though there is a commit [1] upstream that updates `iwlwifi` binaries tagged after the release though I don't know whether it'll help or not.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=f9b0071de99f29159718d3c67030256799901a2b
