From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.qiskit: 0.17.0 -> 0.18.2
Date: Fri, 10 Apr 2020 22:24:20 +0000
Message-ID: <84943.c612244458@nixpkgs.nixlore.dev>
In-Reply-To: <84943@nixpkgs.nixlore.dev>
References: <84943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84943#issuecomment-612244458
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python37Packages.qiskit python38Packages.qiskit-ignis

``python38Packages.qiskit`` is not available due to upstream breakages in ``master`` (I think ``pythonPackages.aiohttp -> ... -> pythonPackages.qiskit-ibmq-provider``). Building ignis builds [terra, air, ignis], so it's a good enough proxy.
