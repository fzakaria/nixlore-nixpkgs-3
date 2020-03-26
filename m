From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.nevergrad: init at 0.3.2
Date: Thu, 26 Mar 2020 20:00:15 +0000
Message-ID: <80424.r382370107@nixpkgs.nixlore.dev>
In-Reply-To: <80424@nixpkgs.nixlore.dev>
References: <80424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80424#pullrequestreview-382370107
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails (test failures) with ``nixpkgs-review pr 80424`` for ``python37Packages.nevergrad``
Full build log: https://pastebin.com/tvB9ibfc
``python38Packages.nevergrad`` also fails, but due to broken ``python38Packages.pytorch``.
