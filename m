From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkos: 2.2.7 -> 5.1.1
Date: Thu, 30 Jan 2025 23:10:55 +0000
Message-ID: <378092.c2625829166@nixpkgs.nixlore.dev>
In-Reply-To: <378092@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092#issuecomment-2625829166
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250130231055.iqYXNTEJy4zSXp_3GZ4eY6muNWqXSTaHCex3bchvWbA@z>

When running `snarkos --version` should return something like this: 

```bash
snarkos --version
snarkos 3.1.0 refs/heads/staging e582dc80b8d12c13a5b2c755d3e765779908d21f features=[]
```
How can I get the commit hash and refs while building the package?
https://github.com/ProvableHQ/snarkOS/blob/8235503f227161258cca747a2a52349da4a7a33e/snarkos/main.rs#L53
