From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: revert "enable RDMA for all supported platforms"
Date: Thu, 24 Dec 2026 11:00:29 +0000
Message-ID: <559864.c8030595328@nixpkgs.nixlore.dev>
In-Reply-To: <559864@nixpkgs.nixlore.dev>
References: <559864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559864#issuecomment-8030595328
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think enabling `rdma-core` by default broke `ecapture`: https://github.com/NixOS/nixpkgs/pull/606856
