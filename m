From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to update resolv.conf within container
Date: Sun, 21 Jul 2019 19:58:14 +0000
Message-ID: <65239.c513583021@nixpkgs.nixlore.dev>
In-Reply-To: <65239@nixpkgs.nixlore.dev>
References: <65239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65239#issuecomment-513583021
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please disregard. I misread the documentation: running containers need a restart to pick up changes and docker succeeds in updating resolv.conf independent of whether it is a symlink or not.
