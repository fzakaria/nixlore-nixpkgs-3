From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reptyr: enable on 32-bit ARM Linux and x86 FreeBSD
Date: Fri, 30 Nov 2018 14:35:35 +0000
Message-ID: <51259.c443221771@nixpkgs.nixlore.dev>
In-Reply-To: <51259@nixpkgs.nixlore.dev>
References: <51259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51259#issuecomment-443221771
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`platforms.linux` would include aarch64-linux and it seems it fails to build on ARMv8
