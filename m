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
Message-ID: <20261228115826.D0pdi_OPxdy66nlUhfFf-w7DXH5ekupBzYhKurlNI-I@z>

@mdaniels5757 The aarch64-linux failure may be a flaky test, which failed on Hydra's aarch64-linux before (https://hydra.nixos.org/build/352530216). I pushed a fix: https://github.com/NixOS/nixpkgs/pull/608069/changes/128eb317ba6bf996a3e302c13d1619b551443d53. Could you please re-run aarch64-linux? If it still fails, could you share the log? Thanks!
