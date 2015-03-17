From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Tue, 17 Mar 2015 07:56:52 +0000
Message-ID: <3594.c82191174@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-82191174
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed 1e4ba025c260fa6852765e9f5c59e985f10c6a43.

PS: `/nix/store/kdfywafkcyhnws66i06va6vn83xihzmi-hydra-0.1pre1234-abcdef/bin/hydra-eval-jobs /home/ielectric/dev/nixpkgs/nixos/release-combined.nix  >/dev/null` gets killed by OOM on my 8GB of ram.
