From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: init at 1.9.0
Date: Thu, 18 Jul 2019 11:17:53 +0000
Message-ID: <44028.c512774691@nixpkgs.nixlore.dev>
In-Reply-To: <44028@nixpkgs.nixlore.dev>
References: <44028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44028#issuecomment-512774691
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've written a tool that creates the default.nix and does about 90% of the work. You can use it via "nix-shell -p nixpkgs --run "python-package-init airflow" for example. It makes the creation of theae
