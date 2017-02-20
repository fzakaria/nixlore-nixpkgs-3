From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer tests fail with random errors
Date: Mon, 20 Feb 2017 17:00:45 +0000
Message-ID: <23020.c281131896@nixpkgs.nixlore.dev>
In-Reply-To: <23020@nixpkgs.nixlore.dev>
References: <23020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23020#issuecomment-281131896
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By nested virtualization I mean running `nix-build -A tests.installer.simple.x86_64-linux nixos/release.nix` in a virtual machine (in my case, something managed by VMWare VCenter)
