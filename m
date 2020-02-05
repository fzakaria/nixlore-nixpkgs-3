From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running NixOS inside Docker
Date: Wed, 05 Feb 2020 01:09:03 +0000
Message-ID: <2878.c582193534@nixpkgs.nixlore.dev>
In-Reply-To: <2878@nixpkgs.nixlore.dev>
References: <2878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2878#issuecomment-582193534
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running Nix**OS** inside docker requires running systemd, which doesn't work in there. There's multiple solutions available these days to

 - build Docker images containing single applications
 - build declarative/imperative docker containers and run them from NixOS
 - build NixOS to run inside an nspawn container

Other proposed things above (firecracker and whatnot) probably should go into a separate issue, but I don't see anything actionable here.

I propose closing this issue.
