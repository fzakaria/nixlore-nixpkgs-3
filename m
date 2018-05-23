From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 23 May 2018 16:23:23 +0000
Message-ID: <28029.c391410085@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-391410085
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghc` on staging is [broken](https://github.com/NixOS/nixpkgs/issues/40279) and I think it is due to this change.
https://hydra.nixos.org/build/72807800

Please investigate this further as staging has been blocked now for over a month.
