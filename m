From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-terra: init at 0.12.0
Date: Mon, 24 Feb 2020 14:21:03 +0000
Message-ID: <80464.c590342265@nixpkgs.nixlore.dev>
In-Reply-To: <80464@nixpkgs.nixlore.dev>
References: <80464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80464#issuecomment-590342265
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python37Packages.qiskit-terra python38Packages.qiskit-terra
Removed test & example dirs in ``postCheck``. Clarified a few comments. Should be good now.
