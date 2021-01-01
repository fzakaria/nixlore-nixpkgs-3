From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperkit: init at 0.20190201
Date: Fri, 01 Jan 2021 18:32:41 +0000
Message-ID: <65357.c753361630@nixpkgs.nixlore.dev>
In-Reply-To: <65357@nixpkgs.nixlore.dev>
References: <65357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65357#issuecomment-753361630
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this identical to pkgs/applications/networking/cluster/docker-machine/hyperkit.nix?

It looks like that (docker-machine/hyperkit.nix) is a docker-machine driver for this. I'll rephrase in relation to homebrew's formula, since they appear to have both:
- docker-machine/hyperkit.nix looks like an analogue of https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/docker-machine-driver-hyperkit.rb 
- pkgs/applications/virtualization/hyperkit/default.nix introduced here looks like the analogue of https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/hyperkit.rb
