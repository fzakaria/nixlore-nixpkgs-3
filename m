From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wine: enable build on aarch64-darwin
Date: Tue, 01 Dec 2026 16:47:49 +0000
Message-ID: <596152.c7318246080@nixpkgs.nixlore.dev>
In-Reply-To: <596152@nixpkgs.nixlore.dev>
References: <596152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596152#issuecomment-7318246080
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201164749.gigRZw4GyP6s6nPt-suma7WYEsyFZ8P5ovjqokofm8U@z>

Linux rebuilds are probably due to the name change in the MingW LLVM package. I can drop that to avoid rebuilds on Linux.
