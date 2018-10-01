From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures (aarch64)
Date: Mon, 01 Oct 2018 15:54:42 +0000
Message-ID: <45962.c425960372@nixpkgs.nixlore.dev>
In-Reply-To: <45962@nixpkgs.nixlore.dev>
References: <45962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45962#issuecomment-425960372
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged and backported #47564. Could someone with access rights please restart the bunch of timed-out aarch64 jobs on Hydra? Most of them seem kernel-related. @samueldr @vcunat
