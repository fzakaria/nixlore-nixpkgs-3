From: "timvisee" <timvisee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: init at 0.2.36
Date: Mon, 18 Mar 2019 18:42:44 +0000
Message-ID: <57776.c474050078@nixpkgs.nixlore.dev>
In-Reply-To: <57776@nixpkgs.nixlore.dev>
References: <57776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57776#issuecomment-474050078
X-GitHub-Login: timvisee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `cargo` fails to update it's package index due to a failing SSL handshake. Could this be because of missing/outdated SSL certificates or an incorrect host configuration?

See this log: https://logs.nix.ci/?attempt_id=765d3576-eb30-4c9d-8c7a-ca36aa030751&key=nixos%2Fnixpkgs.57776
