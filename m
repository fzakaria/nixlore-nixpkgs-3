From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: 4.1.0 -> 4.2.0, including patch for minor CVE-2019-15890
Date: Thu, 26 Dec 2019 23:07:31 +0000
Message-ID: <76065.c569147543@nixpkgs.nixlore.dev>
In-Reply-To: <76065@nixpkgs.nixlore.dev>
References: <76065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76065#issuecomment-569147543
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a quick shot. Looks good.

## Testing done

- [x] Booting grml LiveCD with qemu-system-x86_64
- [x] Booting RISC-V kernel in qemu-system-riscv64
