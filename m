From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: flag to indicate 32bit emulation support
Date: Sat, 12 Jan 2019 13:29:12 +0000
Message-ID: <53511.c453747580@nixpkgs.nixlore.dev>
In-Reply-To: <53511@nixpkgs.nixlore.dev>
References: <53511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53511#issuecomment-453747580
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried `requiredKernelConfig` but that is not enforced if the kernel exposes a `features` attr. Making the check unconditional results in what appears to be spurious assert failures, so I'm a little unsure whether the required kernel config feature actually works ...
