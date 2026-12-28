From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl: fix build
Date: Mon, 28 Dec 2026 11:58:26 +0000
Message-ID: <608069.c8149469628@nixpkgs.nixlore.dev>
In-Reply-To: <608069@nixpkgs.nixlore.dev>
References: <608069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608069#issuecomment-8149469628
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 The aarch64-linux failure may be a flaky test, which failed on Hydra's aarch64-linux before (https://hydra.nixos.org/build/352530216). I pushed a fix: https://github.com/NixOS/nixpkgs/pull/608069/changes/0bce40137c175ff103ef2ea57643ba903e7d86f8. Could you please re-run aarch64-linux? If it still fails, could you share the log? Thanks!
