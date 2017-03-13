From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell Packages: jailbreak strict-io
Date: Mon, 13 Mar 2017 14:14:08 +0000
Message-ID: <23836.c286118967@nixpkgs.nixlore.dev>
In-Reply-To: <23836@nixpkgs.nixlore.dev>
References: <23836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23836#issuecomment-286118967
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a full Haskell rebuild (Hydra shows >18k jobs).  Maybe move to staging instead to make it easier for Hydra?
