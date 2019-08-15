From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update PyPy and FOSS EDA tools
Date: Thu, 15 Aug 2019 07:09:36 +0000
Message-ID: <66596.c521540433@nixpkgs.nixlore.dev>
In-Reply-To: <66596@nixpkgs.nixlore.dev>
References: <66596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66596#issuecomment-521540433
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, `-DSERIALIZE_CHIPDB=OFF` was (effectively) default [until recently](https://github.com/YosysHQ/nextpnr/issues/296). The serialization slows down the build a lot and I personally don't have any issues with building it on a 16 GiB RAM laptop, though I do have swap.

Not sure what happened with the aarch64-linux build there...
