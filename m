From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27Packages.colorlog: 4.0.2 -> 4.1.0
Date: Tue, 24 Mar 2020 20:48:29 +0000
Message-ID: <83192.c603496776@nixpkgs.nixlore.dev>
In-Reply-To: <83192@nixpkgs.nixlore.dev>
References: <83192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83192#issuecomment-603496776
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also regression in ``esphome`` and ``python37Packages.optuna``. I have a working patch (well, "working" b/c the original package is untested) for ``esphome``, how should I submit it?

I also spent far too long on ``airflow-airstream``, but decided to give up. It requires too many out-of-tree dependencies. CC @costrouc @ingenieroariel (``apache-airflow`` maintainers)
