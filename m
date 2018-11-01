From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel Wireless 7260 not detected
Date: Thu, 01 Nov 2018 14:36:39 +0000
Message-ID: <49580.c435060237@nixpkgs.nixlore.dev>
In-Reply-To: <49580@nixpkgs.nixlore.dev>
References: <49580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49580#issuecomment-435060237
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the `iwlwifi` module need firmware? If so, you'll need to identify which package has the firmware you need and add it to `hardware.firmware` in `configuration.nix`.
