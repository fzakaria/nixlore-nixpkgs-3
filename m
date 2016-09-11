From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: Add module.
Date: Sun, 11 Sep 2016 21:31:28 +0000
Message-ID: <18515.c246206062@nixpkgs.nixlore.dev>
In-Reply-To: <18515@nixpkgs.nixlore.dev>
References: <18515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18515#issuecomment-246206062
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved the prometheus service to the folder `nixos/modules/services/monitoring/prometheus` in 80f38e9032a8fc3af44a04800e1e149f30b00603. Please put `node-exporter.nix` in there. ;)
