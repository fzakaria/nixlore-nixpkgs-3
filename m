From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-aer: init at 0.4.1
Date: Tue, 24 Mar 2020 17:38:11 +0000
Message-ID: <80662.c603397176@nixpkgs.nixlore.dev>
In-Reply-To: <80662@nixpkgs.nixlore.dev>
References: <80662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80662#issuecomment-603397176
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer, all dependencies of this have been resolved. Updated to latest version. Builds cleanly, minus python3.8 build due to ``scikit-build`` failure #83305.
