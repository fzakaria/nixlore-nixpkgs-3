From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.optuna: init at 0.13.0
Date: Sat, 13 Jul 2019 00:01:35 +0000
Message-ID: <64642.c511067489@nixpkgs.nixlore.dev>
In-Reply-To: <64642@nixpkgs.nixlore.dev>
References: <64642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64642#issuecomment-511067489
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, `python27Packages.cliff` fails to build simply because of its dependency `cmd2` being apparently broken on py27 at the moment (deja vu?).
