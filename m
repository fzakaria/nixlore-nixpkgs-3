From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Mon, 13 Feb 2017 16:55:53 +0000
Message-ID: <21943.c279451831@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-279451831
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scenario: I want to enable somewhat seamless Linux Nix builds inside macOS by running a VM in the background, the same way we run Docker containers on macOS today. Keeping the VM-centric path by default will just be confusing and off-putting to folks who want to try this sort of thing out and who are tempted to press one of the big EC2 buttons on http://nixos.org/nixos/download.html, which is easier by far (if you're used to EC2) than any of the other "try it out" mechanisms on that page.
