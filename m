From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running NixOS inside Docker
Date: Thu, 19 Jun 2014 09:35:56 +0000
Message-ID: <2878.c46541006@nixpkgs.nixlore.dev>
In-Reply-To: <2878@nixpkgs.nixlore.dev>
References: <2878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2878#issuecomment-46541006
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So patch for running systemd has been applied to docker master(libcontainer), and you can test it by updating and patching docker https://github.com/NixOS/nixpkgs/pull/3015. Now when it looks more promising, i will try to get nixos running inside docker.
