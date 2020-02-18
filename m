From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: fix "bash: Argument list too long" error (release-19.09)
Date: Tue, 18 Feb 2020 09:28:45 +0000
Message-ID: <80420.c587362545@nixpkgs.nixlore.dev>
In-Reply-To: <80420@nixpkgs.nixlore.dev>
References: <80420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80420#issuecomment-587362545
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS `boot` test is [using](https://github.com/NixOS/nixpkgs/blob/847bf0b8f1702bcdf4f8197e0d18ea75b8d70409/nixos/tests/boot.nix#L55) `symlinkJoin` so let's test it:

@GrahamcOfBorg test boot
