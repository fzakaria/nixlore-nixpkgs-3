From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Wed, 16 Dec 2026 12:43:32 +0000
Message-ID: <595980.c7771045834@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7771045834
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the building itself is what's taking more memory. it takes resources for the compiler to optimize the build for release profile. since the compiler doesn't optimize for debug builds, it doesn't use as much memory
