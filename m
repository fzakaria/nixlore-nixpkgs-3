From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cvxpy: add explicit numpy/scipy dependencies
Date: Fri, 03 Apr 2020 14:10:24 +0000
Message-ID: <84120.c608454902@nixpkgs.nixlore.dev>
In-Reply-To: <84120@nixpkgs.nixlore.dev>
References: <84120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84120#issuecomment-608454902
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: borg won't build it due to upstream unfree mkl dependency, which will be fixed in #84124. Builds locally.

``nixpkgs-review pr 84120``
https://github.com/NixOS/nixpkgs/pull/84120
6 package built:
python37Packages.cvxpy python37Packages.qiskit-aer python37Packages.qiskit-ignis python38Packages.cvxpy python38Packages.qiskit-aer python38Packages.qiskit-ignis
