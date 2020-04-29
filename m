From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Wed, 29 Apr 2020 16:18:43 +0000
Message-ID: <85418.c621316009@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-621316009
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like an instance of #85563. Was the error just that the `extraInitrd` file no longer existed, or was the initrd secrets code somehow running on the old generations and failing? If the former, we should maybe just ditch the advice to `rm` it to save people problems rolling back.
