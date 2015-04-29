From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Wed, 29 Apr 2015 04:48:56 +0000
Message-ID: <7370.c97303504@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-97303504
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: clobbering /root/.nix-channels, I figured it would be fine because at that point no user will have ever touched the system. Once they touch the system, it won't get clobbered again due to the behavior I just mentioned.
