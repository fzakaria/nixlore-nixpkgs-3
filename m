From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pylatexenc: 2.1 -> 2.2
Date: Tue, 21 Apr 2020 12:55:11 +0000
Message-ID: <85676.c617161182@nixpkgs.nixlore.dev>
In-Reply-To: <85676@nixpkgs.nixlore.dev>
References: <85676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85676#issuecomment-617161182
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python27Packages.pylatexenc python37Packages.pylatexenc python38Packages.pylatexenc
downstream packages like ``python3Packages.qiskit-terra`` currently fail due to #83888 merge causing scipy failures (see https://github.com/NixOS/nixpkgs/pull/84943#issuecomment-617154731), so ``nixpkgs-review pr 85676`` doesn't run cleanly.
