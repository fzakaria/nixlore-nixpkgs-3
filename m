From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Wed, 04 Dec 2019 05:16:23 +0000
Message-ID: <66601.c561480853@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-561480853
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this configuration be the default for any laptop that has an iGPU intel and dGPU NVIDIA? If so, this replaces just doing `xserver.videoDrivers = [ "intel" "nvidia" ];`.

Does it also work in the case where there are multiple dGPUs?
