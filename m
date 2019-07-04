From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: Add wireguard-related options.
Date: Thu, 04 Jul 2019 20:03:36 +0000
Message-ID: <64040.c508567352@nixpkgs.nixlore.dev>
In-Reply-To: <64040@nixpkgs.nixlore.dev>
References: <64040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64040#issuecomment-508567352
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for PrivateKey and PreshareKey, why not include them also but give a warning in the description? There might be good reason to use them even if they become world-accessible in the nix store.
