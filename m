From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect to Nix store via SSH
Date: Tue, 07 Jan 2020 18:43:37 +0000
Message-ID: <76860.c571717388@nixpkgs.nixlore.dev>
In-Reply-To: <76860@nixpkgs.nixlore.dev>
References: <76860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76860#issuecomment-571717388
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma I also noticed that running as root first was useful for adding to root known-hosts and then worked from user space
