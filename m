From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer iso does not boot with AMD Ryzen 7 with Vega 10 integrated graphics
Date: Mon, 21 Jan 2019 02:37:18 +0000
Message-ID: <54378.c455930980@nixpkgs.nixlore.dev>
In-Reply-To: <54378@nixpkgs.nixlore.dev>
References: <54378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54378#issuecomment-455930980
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A random search of *Ryzen 7 2700U grub* thinking it might be grub failing to hand-off to the kernel 

`noapic` or `acpi=noirq` may be relevant, but that's a random guess coming from results for other laptops. though with the same CPU.
