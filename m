From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Compute Engine image fails to fetch SSH keys
Date: Fri, 31 Mar 2017 02:12:45 +0000
Message-ID: <24273.c290596380@nixpkgs.nixlore.dev>
In-Reply-To: <24273@nixpkgs.nixlore.dev>
References: <24273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24273#issuecomment-290596380
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the URLs whence the `fetch-ssh-keys` systemd service  [(1)]
attempts to fetch SSH keys are obsolete [(2)].

[(1)]: <https://github.com/NixOS/nixpkgs/blob/a4ac5506f57f767fd53aebd0eeea8db4c911f83f/nixos/modules/virtualisation/google-compute-image.nix#L132-L196>
[(2)]: <https://cloud.google.com/compute/docs/instances/ssh-keys#metadatavalues>
