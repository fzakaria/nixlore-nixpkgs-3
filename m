From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: Incorrect file system settings when using btrfs subvolumes
Date: Sun, 06 Jan 2019 13:00:14 +0000
Message-ID: <53177.c451739866@nixpkgs.nixlore.dev>
In-Reply-To: <53177@nixpkgs.nixlore.dev>
References: <53177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53177#issuecomment-451739866
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add:
- the output of  `findmnt` prior to running `nixos-generate-config`
- the output of `nixos-generate-config --show-hardware-config`

Feel free to (carefully) anonymize the output of the above. The above commands should illustrate which mount points you have set and what `nixos-generate-config` is coming up with.
