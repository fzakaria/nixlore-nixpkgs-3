From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS unstable fails to build with latest Kernel
Date: Wed, 17 Apr 2019 12:44:55 +0000
Message-ID: <59770.c484066846@nixpkgs.nixlore.dev>
In-Reply-To: <59770@nixpkgs.nixlore.dev>
References: <59770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59770#issuecomment-484066846
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Maybe adding an "these two options are incompatible with each other" would help. Or a kernel version check in the zfs package
