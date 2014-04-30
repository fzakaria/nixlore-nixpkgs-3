From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Grub Update
Date: Wed, 30 Apr 2014 21:37:09 +0000
Message-ID: <2449.c41854139@nixpkgs.nixlore.dev>
In-Reply-To: <2449@nixpkgs.nixlore.dev>
References: <2449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2449#issuecomment-41854139
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcumming Yes, it would be great if we could test full zfs root without separate datasets, /boot and /nix in separate datasets, and then the usual ext2 /boot with a zfs root. Even a zfs dataset /boot with root in a non-top level dataset.
