From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub on nix-17.09 and nix-unstable doesn't respect efiSupport
Date: Tue, 09 Jan 2018 17:34:17 +0000
Message-ID: <33593.c356356776@nixpkgs.nixlore.dev>
In-Reply-To: <33593@nixpkgs.nixlore.dev>
References: <33593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33593#issuecomment-356356776
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps boot.loader.grub.efiSupport should be interpreted as "efi-support-in-addition-to-bios"?
