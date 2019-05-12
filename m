From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8821ce: update for Linux 5.0 and 5.1 compatibility
Date: Sun, 12 May 2019 01:44:31 +0000
Message-ID: <61332.c491557265@nixpkgs.nixlore.dev>
In-Reply-To: <61332@nixpkgs.nixlore.dev>
References: <61332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61332#issuecomment-491557265
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had been using a private derivation for this networking adapter for a long time as I didn't notice when it was added to nixpkgs. I happened to see a broken build for it on hydra for current kernels the other day; this should fix it.
