From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkos: 2.2.7 -> 5.1.1
Date: Thu, 30 Jan 2025 23:06:29 +0000
Message-ID: <378092.c2625807502@nixpkgs.nixlore.dev>
In-Reply-To: <378092@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092#issuecomment-2625807502
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250130230629.dKIwpGI6gTEwKRUMhS7lDfDiczjWAKoectJR98QUBf0@z>

At snarkos they have an update subcommand :
```bash
snarkos update --help
Update snarkOS

Usage: snarkos update [OPTIONS]

Options:
  -l, --list               Lists all available versions of snarkOS
  -q, --quiet              Suppress outputs to terminal
  -v, --version <VERSION>  Update to specified version
  -h, --help               Print help
  ```
  This I assume should not be used when running on nix, how should I handle it?
