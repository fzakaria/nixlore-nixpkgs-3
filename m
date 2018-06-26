From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] 1password: check binary code signature during build
Date: Tue, 26 Jun 2018 16:00:41 +0000
Message-ID: <42580.c400366109@nixpkgs.nixlore.dev>
In-Reply-To: <42580@nixpkgs.nixlore.dev>
References: <42580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42580#issuecomment-400366109
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the long run it would be better to fetch and cache them like we do with sources or patches.
But that requires a stable download URL plus an additional step of verifying the key's fingerprint.
Probably  leads to an abstraction like `fetchpubkey` ...
